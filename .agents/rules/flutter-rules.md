\## 3. Architecture - MVC Pattern



\- Follow MVC (Model-View-Controller) architecture.

\- Use MVC as the standard folder structure for the entire project.

\- Do not use Clean Architecture or MVVM unless explicitly requested.

\- Separate UI, business logic, and data models.

\- Keep controllers responsible for application logic and state management.

\- Keep views responsible for UI presentation only.

\- Keep models responsible for data structures and serialization.

\- Avoid putting business logic inside View widgets.

\- Keep API calls and services organized separately.

\- Use reusable widgets and shared components.



\## 4. Folder Structure



Follow this folder structure:



lib/

&#x20; core/

&#x20;   constants/

&#x20;   theme/

&#x20;   utils/

&#x20;   network/

&#x20;   widgets/



&#x20; models/

&#x20;   user\_model.dart

&#x20;   product\_model.dart



&#x20; controllers/

&#x20;   auth\_controller.dart

&#x20;   home\_controller.dart



&#x20; views/

&#x20;   auth/

&#x20;     login\_view.dart

&#x20;     register\_view.dart

&#x20;   home/

&#x20;     home\_view.dart

&#x20;   profile/

&#x20;     profile\_view.dart



&#x20; services/

&#x20;   api\_service.dart

&#x20;   auth\_service.dart



&#x20; widgets/

&#x20;   custom\_button.dart

&#x20;   custom\_text\_field.dart



&#x20; main.dart



\## 5. MVC Rules



\- Every screen must have its corresponding controller when business logic is needed.

\- Controllers must not contain UI code.

\- Views must not contain API requests directly.

\- Models must not contain UI widgets.

\- Services handle external API and database communication.

\- Shared widgets must be reusable.

\- Do not create unnecessary folders or files.

\- Follow consistent naming conventions.

\- Before adding a new feature, inspect the existing MVC structure and follow the same organization.

\- Never change the project architecture without approval.

