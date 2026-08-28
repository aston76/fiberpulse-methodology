# Privacy data flow v1

| Data | Local | M-Lab | FiberPulse cloud | Public |
|---|---|---|---|---|
| Public IP | not persisted | governed by M-Lab | transient only | never by FiberPulse |
| Download/upload/min RTT | yes | yes | explicit opt-in | aggregate only |
| SSID/BSSID | never raw | no | no | no |
| Wi-Fi quality | yes | no | coarse opt-in | aggregate only |
| Declared ISP/plan | yes | no | explicit opt-in | grouped |
| Province/city | optional | no | explicit opt-in | thresholded |
| Installation ID | yes | no | pseudonymous | no |
| Reports | local | no | no | no |
