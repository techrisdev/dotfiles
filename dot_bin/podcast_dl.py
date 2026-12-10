#!/usr/bin/env python3
"""Download a YouTube podcast playlist as tagged AAC files for an iPod classic.

Needs: ffmpeg, deno, and  pip install -U "yt-dlp[default]" mutagen
"""
import argparse, re, subprocess, sys, tempfile
from pathlib import Path

from mutagen.mp4 import MP4, MP4Cover
from yt_dlp import YoutubeDL

# Checked in order. Add your own pattern if a podcast numbers differently.
PATTERNS = [
    r"\bS(?P<s>\d{1,2})\s*[:.\- ]?\s*E(?P<e>\d{1,4})\b",
    r"(?:\b(?:episode|ep\.?|folge|e)\s*#?\s*)(?P<e>\d{1,4})\b",
    r"#\s*(?P<e>\d{1,4})\b",
    r"^\s*(?!(?:19|20)\d\d\b)(?P<e>\d{1,4})\s*(?:[:|–—]|\.\s|-\s)",
]
SEP = r"\s*(?:\||\s[-–—]\s|[–—]|:\s)\s*"


def key(text):
    return re.sub(r"\W+", "", text).casefold()


def parse_title(raw, podcast):
    season = episode = None
    title = raw
    for pat in PATTERNS:
        m = re.search(pat, title, re.I)
        if m:
            episode = int(m["e"])
            season = int(m["s"]) if m.groupdict().get("s") else None
            title = title[:m.start()] + " | " + title[m.end():]
            break
    title = re.sub(r"[\(\[]\s*(?:\|\s*)?[\)\]]", "", title)
    title = re.sub(r"[\(\[](?:full episode|official|video|audio|hd|4k)[^\)\]]*[\)\]]", "", title, flags=re.I)
    parts = [p.strip(" -–—:|#,.") for p in re.split(SEP, title)]
    parts = [p for p in parts if p and key(p) not in (key(podcast), key(podcast) + "podcast")]
    return season, episode, " - ".join(parts) or raw.strip()


def safe_name(text):
    text = re.sub(r'[<>:"/\\|?*\x00-\x1f]', " ", text)
    return re.sub(r"\s+", " ", text).strip(" .")[:120]


def ffmpeg(*args):
    subprocess.run(["ffmpeg", "-hide_banner", "-loglevel", "error", "-y", *map(str, args)], check=True)


def process(url, podcast, args, out_dir):
    with tempfile.TemporaryDirectory() as tmp:
        tmp = Path(tmp)
        opts = {"format": "bestaudio[abr<=160]/bestaudio/best", "writethumbnail": True,
                "outtmpl": str(tmp / "src.%(ext)s"), "quiet": True, "noplaylist": True}
        with YoutubeDL(opts) as ydl:
            info = ydl.extract_info(url, download=True)

        images = [p for p in tmp.iterdir() if p.suffix.lower() in (".jpg", ".jpeg", ".png", ".webp")]
        audio = next(p for p in tmp.iterdir() if p not in images)

        season, ep, title = parse_title(info["title"], podcast)
        prefix = (f"S{season:02}" if season else "") + (f"E{ep:03}" if ep is not None else "")
        date = info.get("upload_date") or ""
        if not prefix:
            prefix = date
        name = safe_name(" - ".join(x for x in (podcast, prefix, title) if x))
        target = out_dir / f"{name} [{info['id']}].m4a" if (out_dir / f"{name}.m4a").exists() else out_dir / f"{name}.m4a"

        encoded = tmp / "out.m4a"
        cmd = ["-i", audio, "-vn", "-c:a", "aac", "-b:a", "64k" if args.mono else "128k",
               "-ar", "44100", "-ac", "1" if args.mono else "2"]
        if args.normalize:
            cmd += ["-af", "loudnorm=I=-16:TP=-1.5:LRA=11"]
        ffmpeg(*cmd, "-movflags", "+faststart", encoded)

        tags = MP4(encoded)
        desc = (info.get("description") or "").strip()
        tags["\xa9nam"] = [title]
        tags["\xa9alb"] = [podcast]
        tags["\xa9ART"] = tags["aART"] = [args.author or info.get("channel") or podcast]
        tags["\xa9gen"] = ["Podcast"]
        if date:
            tags["\xa9day"] = [f"{date[:4]}-{date[4:6]}-{date[6:]}T00:00:00Z"]
        if ep is not None:
            tags["trkn"] = [(ep, 0)]
        if season:
            tags["disk"] = [(season, 0)]
        tags["desc"] = [desc[:255]]
        tags["ldes"] = [desc]
        tags["\xa9cmt"] = [info.get("webpage_url", url)]
        if not args.as_music:
            tags["pcst"] = True
            tags["stik"] = [21]  # media kind: podcast
            tags["catg"] = ["Podcast"]
        if images:
            cover = tmp / "cover_square.jpg"
            ffmpeg("-i", images[0], "-vf",
                   "scale=600:600:force_original_aspect_ratio=decrease,pad=600:600:(ow-iw)/2:(oh-ih)/2",
                   "-frames:v", "1", "-pix_fmt", "yuvj420p", cover)
            tags["covr"] = [MP4Cover(cover.read_bytes(), imageformat=MP4Cover.FORMAT_JPEG)]
        tags.save()
        target.write_bytes(encoded.read_bytes())
        print(f"  saved: {target.name}")


def main():
    ap = argparse.ArgumentParser(description=__doc__)
    ap.add_argument("url", help="playlist URL (use quotes)")
    ap.add_argument("-o", "--output", default="Podcasts")
    ap.add_argument("--podcast", help="podcast name (default: playlist title)")
    ap.add_argument("--author", help="host/artist (default: channel name)")
    ap.add_argument("--mono", action="store_true", help="64k mono, smaller files")
    ap.add_argument("--normalize", action="store_true", help="even out loudness")
    ap.add_argument("--as-music", action="store_true", help="don't flag as podcast")
    ap.add_argument("--dry-run", action="store_true", help="only show detected metadata")
    args = ap.parse_args()

    with YoutubeDL({"extract_flat": "in_playlist", "quiet": True}) as ydl:
        pl = ydl.extract_info(args.url, download=False)
    entries = pl.get("entries") or [pl]
    podcast = args.podcast or re.sub(
        r"\s*[\(\[|\-–—:]*\s*(full episodes|all episodes|playlist)[\)\]]?\s*$", "",
        pl.get("title", "Podcast"), flags=re.I).strip() or "Podcast"
    out_dir = Path(args.output) / safe_name(podcast)
    out_dir.mkdir(parents=True, exist_ok=True)
    archive = out_dir / ".downloaded"
    done = set(archive.read_text().split()) if archive.exists() else set()
    failed = []

    print(f"Podcast: {podcast}")
    for entry in entries:
        if not entry or entry.get("title") in ("[Private video]", "[Deleted video]"):
            continue
        if args.dry_run:
            s, e, t = parse_title(entry["title"], podcast)
            print(f"S={s or '-'} E={e if e is not None else '-'} | {t}")
            continue
        if entry["id"] in done:
            continue
        print(f"Downloading: {entry['title']}")
        try:
            process(entry.get("url") or entry.get("webpage_url"), podcast, args, out_dir)
            with archive.open("a") as f:
                f.write(entry["id"] + "\n")
        except Exception as exc:
            failed.append(entry["title"])
            print(f"  FAILED: {exc}", file=sys.stderr)

    if failed:
        sys.exit("Failed (run again to retry):\n  " + "\n  ".join(failed))


if __name__ == "__main__":
    main()
