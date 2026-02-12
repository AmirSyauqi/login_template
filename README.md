# login_template

Flutter starter project with reusable quick-action UI components, light/dark theme support, and a liquid-glass style variant.

## QuickActionDefault Guide

### 1. Import

```dart
import 'package:login_template/widget/quick_action_default.dart';
```

### 2. Create action data

Create a list of action items (title + icon).

```dart
// Example (customize as needed)
final actions = <QuickActionItem>[
  const QuickActionItem(title: 'Explore', icon: Icons.explore),
  const QuickActionItem(title: 'Favorites', icon: Icons.favorite),
  const QuickActionItem(title: 'History', icon: Icons.history),
  QuickActionItem(
    title: 'Share',
    icon: Icons.send,
    onTap: () => debugPrint('Share tapped'),
  ),
];
```

### 3. Use the widget

```dart
QuickActionDefault(
  actions: actions,
  variant: QuickActionsVariant.filled,
)
```

## Variants

### Filled

```dart
QuickActionDefault(
  actions: actions,
  variant: QuickActionsVariant.filled,
)
```

### Outlined

```dart
QuickActionDefault(
  actions: actions,
  variant: QuickActionsVariant.outlined,
)
```

### Glass (Liquid Glass)

```dart
QuickActionDefault(
  actions: actions,
  variant: QuickActionsVariant.glass,
)
```

## Customization

You can customize color, size, border radius, and spacing. If not provided, values fall back to theme defaults.

```dart
QuickActionDefault(
  actions: actions,
  variant: QuickActionsVariant.outlined,
  backgroundColor: Colors.white,
  iconColor: Colors.deepOrange,
  textColor: Colors.deepOrange,
  outlineColor: Colors.deepOrange,
  iconSize: 30,
  borderRadius: 18,
  padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 14),
  margin: const EdgeInsets.symmetric(horizontal: 20),
)
```

## API Reference

`QuickActionItem`
- `title`: action label text
- `icon`: action icon
- `onTap`: callback when action is tapped

`QuickActionDefault`
- `actions`: list of `QuickActionItem` (required)
- `variant`: `filled | outlined | glass`
- `maxActions`: max actions allowed (default `4`)
- `margin`: outer spacing around card
- `padding`: inner spacing inside card
- `iconSize`: icon size
- `borderRadius`: card corner radius
- `backgroundColor`: optional card background override
- `iconColor`: optional icon color override
- `textColor`: optional text color override
- `outlineColor`: optional border color override

## Constraints

- `actions` must not be empty.
- This component is designed for a 4-button template by default.
- If `actions.length > maxActions`, assertion fails in debug mode.

## Theme Behavior

- If no custom colors are provided, colors adapt automatically to current light/dark theme.
- If custom colors are provided, they override theme-based defaults.

## Troubleshooting

- Glass effect looks weak:
  - Put the widget over a non-flat background (gradient/image).
  - Use the `glass` variant.
- Icon/text color is not visible:
  - Set `iconColor` and `textColor` explicitly.
- Overflow with many actions:
  - Keep it at 4 actions for this template style.
