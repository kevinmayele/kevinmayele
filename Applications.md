# Looking up a country by its capital

**INF1083 · Angular, NativeScript, TypeScript and RxJS · November 2026**

I built a mobile search exercise around a simple input: enter a capital city and display the country returned by the API. I put the HTTP call and response mapping in an Angular service so the view could work with a small country model.

| Part of the request | How my implementation handled it |
| --- | --- |
| Input | Sent the city name to the capital lookup endpoint. |
| Response | Used RxJS `map` to extract the country's common name and the first capital when present. |
| Missing capital field | Returned an empty display string. |
| Request error | Used `catchError` to return a lookup error to the caller. |

Reviewing the code showed me one limitation. The error path displays the same message for every failed request. If I extend the app, I would distinguish an unknown city from a network outage so the person searching knows whether to change the input or retry.

## Companion lab · NativeScript animations

![The running Browse screen in the iOS simulator](evidence/animation-screen.png)

In a separate mobile exercise, I built a screen with an **Animate** button and a target for opacity, translation, scale and rotation. The screenshot shows the control and its target on the simulator. Motion itself requires running the app.
