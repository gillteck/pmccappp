import 'package:flutter/material.dart';

/// PMCC 4th Watch Mobile Application Brand Colors & Design Tokens
class PMCCColors {
  PMCCColors._();

  // Core Brand Palette
  static const Color deepAubergine = Color(0xFF240A3C); // Primary branding, drawer header, selected tabs, primary buttons
  static const Color cleanWhite = Color(0xFFFFFFFF);    // Dominant app background
  static const Color softLavender = Color(0xFFF2E4FD);   // Secondary cards, featured content, subtle background highlights
  static const Color paleLavender = Color(0xFFF0E6FB);   // Secondary surfaces & subtle card tints
  static const Color royalMagenta = Color(0xFF9424B5);  // Interactive accents, selected indicators, promotional highlights
  static const Color warmGold = Color(0xFFEBC34B);      // Special badges, announcements, star highlights
  static const Color red = Color(0xFFE53935);           // Live status badge & urgent alerts

  // Typography & Text Colors (No pure black #000000 allowed)
  static const Color textPrimary = Color(0xFF240A3C);    // Primary headings & prominent titles
  static const Color textBody = Color(0xFF38224E);       // Main body text & readable content
  static const Color textSecondary = Color(0xFF6B5780);  // Subtitles, metadata & muted text
  static const Color textOnDark = Color(0xFFFFFFFF);     // Text on aubergine/magenta dark backgrounds
  static const Color textSubtleDark = Color(0xFFF2E4FD); // Soft Lavender text on dark purple backgrounds

  // Border Tokens
  static const Color borderLight = Colors.transparent;
  static const Color borderLightEmphasis = Color(0xFF9424B5);
  static const Color borderDark = Colors.transparent;
  static const Color borderDarkEmphasis = Color(0xFF9424B5);

  // Backward Compatibility & Semantic Aliases
  static const Color primaryPurple = deepAubergine;      // Map legacy primary to Deep Aubergine
  static const Color deepPurple = deepAubergine;         // Map legacy deep purple to Deep Aubergine
  static const Color lightPurple = softLavender;        // Map legacy light purple to Soft Lavender
  static const Color royalBlue = royalMagenta;           // Map legacy royal blue to Royal Magenta
  static const Color deepBlue = deepAubergine;          // Map legacy deep blue to Deep Aubergine
  static const Color gold = warmGold;                   // Map legacy gold to Warm Gold
  static const Color white = cleanWhite;                 // Map legacy white to Clean White
  static const Color pureWhite = cleanWhite;             // Map legacy pureWhite to Clean White
  static const Color goldenYellow = warmGold;            // Map legacy golden yellow to Warm Gold
  static const Color orange = Color(0xFFFF7A00);         // Accent orange
  static const Color flameOrange = Color(0xFFFF7A00);    // Legacy alias
  static const Color flameRed = red;                     // Legacy alias
  static const Color brightCyan = royalMagenta;          // Map legacy cyan to Royal Magenta
  static const Color lightBlueSurface = paleLavender;    // Map legacy light surface to Pale Lavender
  static const Color softBlueGrey = Color(0xFF6B5780);   // Map legacy soft blue-grey to secondary text color
  static const Color purpleHighlight = royalMagenta;     // Map legacy purple highlight
  static const Color blueHighlight = royalMagenta;       // Map legacy blue highlight

  // Dark Mode Theme Surfaces
  static const Color darkBackground = Color(0xFF170529); // Deep aubergine dark background
  static const Color darkSurface = deepAubergine;       // Deep Aubergine (#240A3C)
  static const Color darkCard = Color(0xFF330E54);          // Dark aubergine card surface

  // Mapping text for Light & Dark mode themes
  static const Color textLightPrimary = textPrimary;     // #240A3C
  static const Color textLightSecondary = textSecondary; // #6B5780
  static const Color textLightMuted = textSecondary;     // #6B5780

  static const Color textDarkPrimary = textOnDark;       // #FFFFFF
  static const Color textDarkSecondary = textSubtleDark; // #F2E4FD
  static const Color textDarkMuted = Color(0xFFC8B8DB);  // Subtle pale lavender dark text
}
