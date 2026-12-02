import { useState, useEffect } from "react";

// Words are supplied by the caller (from Supabase profile data) so the
// component never displays placeholder persona text. If no words are
// provided the component renders nothing.
export default function Typewriter({ words = [] }: { words?: string[] }) {
  const list = words.filter((w) => w && w.trim());
  // Stable content key so a new array with the same text does not restart
  // the animation on every parent render.
  const wordsKey = list.join("\u0000");

  const [wordIndex, setWordIndex] = useState(0);
  const [charIndex, setCharIndex] = useState(0);
  const [deleting, setDeleting] = useState(false);

  useEffect(() => {
    if (!wordsKey) return;
    setWordIndex(0);
    setCharIndex(0);
    setDeleting(false);
  }, [wordsKey]);

  useEffect(() => {
    if (list.length === 0) return;
    const current = list[wordIndex % list.length];
    let timeout: ReturnType<typeof setTimeout>;

    if (!deleting && charIndex < current.length) {
      timeout = setTimeout(() => setCharIndex((p) => p + 1), 80);
    } else if (!deleting && charIndex === current.length) {
      timeout = setTimeout(() => setDeleting(true), 1500);
    } else if (deleting && charIndex > 0) {
      timeout = setTimeout(() => setCharIndex((p) => p - 1), 40);
    } else if (deleting && charIndex === 0) {
      setDeleting(false);
      setWordIndex((p) => (p + 1) % list.length);
    }

    return () => clearTimeout(timeout);
    // eslint-disable-next-line react-hooks/exhaustive-deps
  }, [charIndex, deleting, wordIndex, wordsKey]);

  if (list.length === 0) return null;

  return (
    <span style={{ display: "inline-flex", alignItems: "center", gap: 2 }}>
      <span style={{
        fontFamily: "'JetBrains Mono', monospace",
        fontSize: "clamp(14px, 2vw, 20px)",
        color: "#F7931A",
        letterSpacing: "0.04em",
      }}>
        {list[wordIndex % list.length].slice(0, charIndex)}
      </span>
      <span style={{
        display: "inline-block", width: 2, height: "1em",
        background: "#F7931A", marginLeft: 2,
        animation: "blink 0.8s step-end infinite",
      }} />
      <style>{`
        @keyframes blink { 0%,100% { opacity: 1; } 50% { opacity: 0; } }
      `}</style>
    </span>
  );
}
