pragma ComponentBehavior: Bound
import QtQuick
import QtQuick.Shapes
import qs
import qs.services
import qs.modules.common
import qs.modules.common.functions
import qs.modules.iris.style
import qs.modules.iris.components
import qs.modules.iris.bar.island

// Lantern: the resting Island as a paper lantern lying on its side. Candlelight comes through the paper from the
// middle, warmed by the wallpaper's accent; bamboo ribs cross it and bow out toward the ends, as a lantern's ribs do,
// the two at the ends heavier like its caps; the time is written on the paper in ink. At rest the light is steady;
// under the pointer it comes up and flickers like a candle in a draught, then settles. Only the rest is the
// lantern's: a song rides as the engine's wings, and every other moment of the Island is iRiS's.
Item {
    id: root
    property var island: null
    readonly property var modes: ["idle", "clock"]
    // The paper is the whole body, edge to edge: a song's wings ride inside it (IrisIsland.faceWings).
    readonly property bool edge: true
    readonly property real d: IrisStyle.density
    readonly property real h: root.island?.compactHeight ?? 42
    // Room for the time and a body's height of paper on each side of it.
    readonly property real contentWidth: clock.implicitWidth + Math.round(2.4 * root.h)
    readonly property real line: Math.max(1, Math.round(1.2 * root.d))
    // Where the paper runs straight: the ribs stay between the body's rounded ends.
    readonly property real end: Math.round(root.height / 2)

    // The light, the paper it shows through and the ink on it.
    readonly property color candle: "#fff1d6" // iris-literal: candlelight through paper, the lantern's own white
    readonly property color paper: ColorUtils.mix(root.candle, IrisStyle.accent, 0.7)
    readonly property color ember: ColorUtils.mix(IrisStyle.accent, IrisStyle.secondaryAccent, 0.7)
    readonly property color ink: ColorUtils.mix("#1a0f0a", IrisStyle.accent, 0.82) // iris-literal: sumi ink, warmed by the accent

    // Steady at rest; under the pointer the flame comes up and flickers. Nothing animates while nobody points at it.
    HoverHandler { id: hover }
    readonly property bool lit: hover.hovered
    property real lift: root.lit ? 1 : 0
    Behavior on lift { NumberAnimation { duration: IrisStyle.duration(320); easing.type: Easing.OutCubic } }
    property real flicker: 0
    SequentialAnimation on flicker {
        running: root.lit && IrisStyle.motionEnabled
        loops: Animation.Infinite
        NumberAnimation { to: 1; duration: 170; easing.type: Easing.OutQuad }
        NumberAnimation { to: 0.35; duration: 130; easing.type: Easing.InOutQuad }
        NumberAnimation { to: 0.85; duration: 210; easing.type: Easing.InOutQuad }
        NumberAnimation { to: 0.15; duration: 260; easing.type: Easing.InOutQuad }
        NumberAnimation { to: 0.6; duration: 190; easing.type: Easing.InOutQuad }
    }
    readonly property real light: 0.9 + root.lift * (0.1 + 0.12 * root.flicker)

    // The lit paper: an oval of candlelight behind the time, the accent's warmth at its rim, gone before the ends.
    // Drawn as a circle and stretched to the body, clipped to the face so no light spills past the paper.
    Item {
        id: paperBox
        anchors.fill: parent
        clip: true

        Item {
            id: glow
            anchors.centerIn: parent
            width: root.height
            height: root.height
            opacity: Math.min(1, root.light)
            transform: Scale {
                origin.x: glow.width / 2
                origin.y: glow.height / 2
                xScale: root.height > 0 ? root.width / root.height : 1
                yScale: 1.25
            }
            Shape {
                anchors.fill: parent
                preferredRendererType: Shape.CurveRenderer
                ShapePath {
                    strokeWidth: -1
                    strokeColor: "transparent"
                    fillGradient: RadialGradient {
                        centerX: glow.width / 2
                        centerY: glow.height / 2
                        centerRadius: glow.width / 2
                        focalX: glow.width / 2
                        focalY: glow.height / 2
                        GradientStop { position: 0; color: root.paper }
                        GradientStop { position: 0.52; color: root.paper }
                        GradientStop { position: 0.78; color: ColorUtils.applyAlpha(root.ember, 0.5) }
                        GradientStop { position: 1; color: ColorUtils.applyAlpha(root.ember, 0) }
                    }
                    startX: 0; startY: 0
                    PathLine { x: glow.width; y: 0 }
                    PathLine { x: glow.width; y: glow.height }
                    PathLine { x: 0; y: glow.height }
                    PathLine { x: 0; y: 0 }
                }
            }
        }
    }

    // The bamboo ribs: thin strokes across the paper, bowing out toward the ends as a lantern's do when it lies on
    // its side. The two at the ends are its caps, heavier and darker.
    readonly property int ribs: Math.max(4, Math.floor((root.width - 2 * root.end) / Math.max(10, root.height * 0.62)))
    Repeater {
        model: root.ribs + 1
        Shape {
            id: rib
            required property int index
            readonly property real along: root.ribs > 0 ? rib.index / root.ribs : 0
            readonly property bool cap: rib.index === 0 || rib.index === root.ribs
            readonly property real x0: root.end + rib.along * (root.width - 2 * root.end)
            readonly property real bow: (rib.along * 2 - 1) * root.height * 0.14
            readonly property real inset: Math.round(root.height * 0.12)
            anchors.fill: parent
            opacity: Math.min(1, root.light)
            preferredRendererType: Shape.CurveRenderer
            ShapePath {
                strokeWidth: rib.cap ? root.line * 1.8 : root.line
                strokeColor: ColorUtils.applyAlpha(root.ink, rib.cap ? 0.5 : 0.2)
                fillColor: "transparent"
                capStyle: ShapePath.RoundCap
                startX: rib.x0
                startY: rib.inset
                PathQuad {
                    x: rib.x0
                    y: root.height - rib.inset
                    controlX: rib.x0 + rib.bow
                    controlY: root.height / 2
                }
            }
        }
    }

    // The paper's edge catches the light, warm all round.
    IslandRim {
        anchors.fill: parent
        line: root.line
        halo: 0.16
        angle: 0
        opacity: 0.6 * Math.min(1, root.light)
        stops: [[0, root.ember], [0.25, root.paper], [0.5, root.ember], [0.75, root.paper], [1, root.ember]]
    }

    // The time, in ink on the paper; the separator in the lantern's red.
    IrisClock {
        id: clock
        anchors.centerIn: parent
        family: IrisStyle.figureFace(pixelSize)
        minorFamily: family
        pixelSize: root.island?.figureSize ?? IrisStyle.typeHeadline
        color: root.ink
        separatorColor: ColorUtils.mix(root.ember, root.ink, 0.55)
    }
}
