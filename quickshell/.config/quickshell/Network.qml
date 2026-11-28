import Quickshell
import Quickshell.Networking
import QtQuick

Rectangle {
    id: networkPill
    radius: width / 2;
    width: 200
    height: 20
    state: (function() {
        if (Networking.connectivity == Networking.Full) {
            return "CONNECTED"
        } else {
            return "DISCONNECTED"
        }
    })()

    readonly property var wifiDevice: {
        const list = Networking.devices?.values ?? [];
        return list.find(d => d.type == DeviceType.Wifi) ?? null;
    }

    readonly property var activeWifi: {
        if (!wifiDevice) return null;
        const nets = wifiDevice.networks?.values ?? [];
        return nets.find(n => n.connected || n.state == ConnectionState.Connected);
    }

    readonly property var signalStrength: {
        Math.round(activeWifi.signalStrength * 100)
    }

    Text {
        id: networkText
        anchors {
            centerIn: parent
        }

        font.family: "0xProto Nerd Font"
        color: CatppuccinMocha.base
    }

    states: [
        State {
            name: "CONNECTED"
            PropertyChanges { networkText.text: `Connected :D (${signalStrength}%)` }
            PropertyChanges { networkPill.color: CatppuccinMocha.blue }
        },
        State {
            name: "DISCONNECTED"
            PropertyChanges { networkText.text: "No Internet :c" }
            PropertyChanges { networkPill.color: CatppuccinMocha.flamingo }
        },
    ]
}
