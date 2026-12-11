# Approved ochre pencil icons

The eight transparent PNGs are stored as original-color Xcode image sets in the [OchrePencil catalog folder](../../prototype/round1/cuiro%20round1/cuiro%20round1/Assets.xcassets/OchrePencil). Their asset names start with CurioPencil, followed by Home, Inbox, Mine, Settings, Select, Insert, Draw or CreateNew.

| Representative color | sRGB hex | Use |
|---|---|---|
| Pencil brown | #79593D | Outlines and hatch marks |
| Warm ochre | #DFB150 | Roof, envelope flap, scarf and other accent patches |

The paper shows through transparent pixels. The textured strokes contain many shades. To obtain these two samples, pool pixels with alpha ≥ 240 from the eight PNGs. Separate ochre pixels where R − B > 85 and G > 125. For each group choose the observed RGB nearest its channel-wise median.

The native navigation, Settings, and journal tool shelf use these assets at their original colors. On December 11, the New Journal redesign replaced the system plus with a white template rendering of CurioPencilCreateNew on pencil brown. An ivory rim and a slightly offset ochre backing define its edge against photographs. The bottom-right tap target is 66 pt. Home, Inbox, Mine, Select, Insert, and Draw use a separate pencil-brown underline for the active state. Insert remains active for its text, shape, and sticker modes. See the [visual guide](Curio_Visual_Guide.md#paper-inspired-ui-with-hand-drawn-pencil-iconography).
