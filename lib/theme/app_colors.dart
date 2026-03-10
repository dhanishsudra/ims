import 'dart:ui';

class AppColors {
  // ── Canvas ──────────────────────────────────────────────────
  static const bg           = Color(0xFF0A0A0F);   // Near-black canvas
  static const surface0     = Color(0xFF111118);   // Card base
  static const surface1     = Color(0xFF18181F);   // Elevated card
  static const surface2     = Color(0xFF1F1F28);   // Modal / sheet bg
  static const surface3     = Color(0xFF26262F);   // Input fill

  // ── Borders ─────────────────────────────────────────────────
  static const border       = Color(0xFF2A2A35);
  static const borderLight  = Color(0xFF222230);
  static const borderFocus  = Color(0xFF5B5BD6);

  // ── Brand ───────────────────────────────────────────────────
  static const indigo       = Color(0xFF5B5BD6);   // Primary action
  static const indigoLight  = Color(0xFF6E6EE5);
  static const indigoDim    = Color(0x335B5BD6);   // Subtle bg tint

  // ── Status ──────────────────────────────────────────────────
  static const emerald      = Color(0xFF3DD68C);   // Success / in-stock
  static const emeraldDim   = Color(0x1A3DD68C);
  static const amber        = Color(0xFFF5A623);   // Warning / low-stock
  static const amberDim     = Color(0x1AF5A623);
  static const rose         = Color(0xFFFF4D6A);   // Danger / out-of-stock
  static const roseDim      = Color(0x1AFF4D6A);
  static const sky          = Color(0xFF38BDF8);   // Info / price

  // ── Text ────────────────────────────────────────────────────
  static const text0        = Color(0xFFF4F4F8);   // Headings
  static const text1        = Color(0xFFB0B0C3);   // Body
  static const text2        = Color(0xFF6B6B80);   // Muted / labels
  static const text3        = Color(0xFF3D3D4F);   // Placeholder

  // ── Category palette (vivid on dark) ────────────────────────
  static const List<Color> palette = [
    Color(0xFF5B5BD6),  // Indigo
    Color(0xFF3DD68C),  // Emerald
    Color(0xFFF5A623),  // Amber
    Color(0xFFFF4D6A),  // Rose
    Color(0xFFA855F7),  // Purple
    Color(0xFF38BDF8),  // Sky
    Color(0xFFFB923C),  // Orange
    Color(0xFF34D399),  // Teal
    Color(0xFFF472B6),  // Pink
    Color(0xFF60A5FA),  // Blue
  ];
}