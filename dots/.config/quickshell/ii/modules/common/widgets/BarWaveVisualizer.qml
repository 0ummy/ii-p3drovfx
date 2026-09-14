import QtQuick
import qs.services
import qs.modules.common

Item {
    id: root

    property list<var> points: []
    property list<var> renderedPoints: []
    property real maxVisualizerValue: 750
    property bool live: true
    property color color: Appearance.m3colors.m3primary
    property real animTime: 0.0
    property real barSpacing: 3

    FrameAnimation {
        running: root.live
        onTriggered: {
            root.animTime += 0.04;
            const count = root.points.length;
            if (count > 0) {
                if (root.renderedPoints.length !== count) {
                    root.renderedPoints = root.points.slice();
                } else {
                    const lerpSpeed = 0.12;
                    const nextPoints = root.renderedPoints.slice();
                    for (let i = 0; i < count; i++) {
                        const target = root.live ? (root.points[i] || 0) : 0;
                        nextPoints[i] += (target - nextPoints[i]) * lerpSpeed;
                    }
                    root.renderedPoints = nextPoints;
                }
            }
        }
    }

    Row {
        id: bars
        anchors.fill: parent
        spacing: root.barSpacing

        Repeater {
            model: root.renderedPoints.length

            delegate: Rectangle {
                required property int index

                width: Math.max(1, (bars.width - root.barSpacing * (root.renderedPoints.length - 1)) / root.renderedPoints.length)
                height: Math.min(root.height, Math.max(0,
                    ((root.renderedPoints[index] || 0) / root.maxVisualizerValue)
                    * (root.height * 0.8)))
                anchors.bottom: parent.bottom
                radius: Math.min(width / 2, 4)
                color: root.color
                opacity: 0.22
            }
        }
    }
}
