import QtQuick
import QtQuick.Shapes
import qs.modules.common.functions
import qs.modules.iris.style

// Lantern's picture in Settings › Design, in its own colours whatever Design is on (a Design shows what it is): a
// summer night with a string of paper lanterns, and below them the Island as one more lantern lying on its side,
// the time written on its paper. The name is printed beside it.
Rectangle {
    id: root
    readonly property real u: height / 100
    clip: true
    gradient: Gradient {
        GradientStop { position: 0; color: "#0e0a1c" } // iris-literal: the picture's own night sky
        GradientStop { position: 0.7; color: "#2c1630" } // iris-literal: the sky toward the festival's glow
        GradientStop { position: 1; color: "#4a2030" } // iris-literal: the festival's glow at the foot
    }

    readonly property color paper: "#ffd9a0" // iris-literal: candlelight through paper
    readonly property color ember: "#ff7a3c" // iris-literal: the lantern's warm rim
    readonly property color ink: "#2a140c" // iris-literal: sumi ink on the paper

    // The string of lanterns across the top, each hanging from the cord.
    Shape {
        anchors.fill: parent
        preferredRendererType: Shape.CurveRenderer
        ShapePath {
            strokeWidth: Math.max(1, 0.5 * root.u)
            strokeColor: "#140a10" // iris-literal: the cord against the sky
            fillColor: "transparent"
            startX: -2 * root.u; startY: 8 * root.u
            PathQuad { x: root.width + 2 * root.u; y: 12 * root.u; controlX: root.width / 2; controlY: 34 * root.u }
        }
    }
    Repeater {
        model: 5
        Insignia {
            required property int index
            readonly property real along: (index + 0.5) / 5
            x: root.width * along - width / 2
            y: (8 + 22 * 4 * along * (1 - along)) * root.u - 2 * root.u
            width: 15 * root.u
            height: width
            ink: "#1a0c10" // iris-literal: the lanterns' frames against the night
            opacity: 0.92
        }
    }

    // The Island: one more lantern, on its side, the time written on it.
    Item {
        id: island
        width: 62 * root.u
        height: 15 * root.u
        x: (root.width - width) / 2
        y: 58 * root.u
        Rectangle {
            anchors.fill: parent
            radius: height / 2
            color: "#1b1016" // iris-literal: the Island's dark body under the paper
            border.width: Math.max(1, 0.4 * root.u)
            border.color: ColorUtils.applyAlpha(root.ember, 0.6)
        }
        Item {
            id: light
            anchors.centerIn: parent
            width: island.height
            height: island.height
            transform: Scale { origin.x: light.width / 2; origin.y: light.height / 2; xScale: island.width / island.height; yScale: 1.25 }
            Shape {
                anchors.fill: parent
                preferredRendererType: Shape.CurveRenderer
                ShapePath {
                    strokeWidth: -1
                    strokeColor: "transparent"
                    fillGradient: RadialGradient {
                        centerX: light.width / 2; centerY: light.height / 2; centerRadius: light.width / 2
                        focalX: light.width / 2; focalY: light.height / 2
                        GradientStop { position: 0; color: root.paper }
                        GradientStop { position: 0.52; color: root.paper }
                        GradientStop { position: 0.8; color: ColorUtils.applyAlpha(root.ember, 0.45) }
                        GradientStop { position: 1; color: ColorUtils.applyAlpha(root.ember, 0) }
                    }
                    startX: 0; startY: 0
                    PathLine { x: light.width; y: 0 }
                    PathLine { x: light.width; y: light.height }
                    PathLine { x: 0; y: light.height }
                    PathLine { x: 0; y: 0 }
                }
            }
        }
        Repeater {
            model: 9
            Rectangle {
                required property int index
                readonly property real along: index / 8
                x: island.height / 2 + along * (island.width - island.height) - width / 2
                y: island.height * 0.12
                width: Math.max(1, (index === 0 || index === 8 ? 0.7 : 0.35) * root.u)
                height: island.height * 0.76
                radius: width / 2
                color: ColorUtils.applyAlpha(root.ink, index === 0 || index === 8 ? 0.55 : 0.22)
            }
        }
        Text {
            anchors.centerIn: parent
            text: "19:00"
            color: root.ink
            font.family: IrisStyle.fontRead
            font.weight: Font.DemiBold
            font.pixelSize: 8.6 * root.u
        }
    }

    // The captions.
    Text {
        x: 6 * root.u
        y: 6 * root.u + 34 * root.u
        text: "HEARTH  /  LANTERN"
        color: "#b9a6b4" // iris-literal: the caption's ink on the night
        font.family: IrisStyle.fontMono
        font.pixelSize: 4 * root.u
        font.letterSpacing: 0.8 * root.u
    }
    Text {
        x: 6 * root.u
        anchors.bottom: parent.bottom
        anchors.bottomMargin: 6 * root.u
        text: "lantern"
        color: "#fff1d6" // iris-literal: candle white, the wordmark
        font.family: IrisStyle.fontRead
        font.weight: Font.DemiBold
        font.pixelSize: 15 * root.u
        font.letterSpacing: -0.6 * root.u
    }
}
