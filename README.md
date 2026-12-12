# Vehicle Dealership Management System (Smalltalk & UML)

An object-oriented vehicle dealership management system built in **Dolphin Smalltalk**, developed as part of the *Programming Paradigms* coursework at **Universidad Tecnológica Nacional – Facultad Regional La Plata (UTN FRLP)**.

The system models inventory management, vehicle polymorphism, interactive user prompts with input validation, and financial/availability statistics for a dealership.

---

## Key Features

* **Object-Oriented Architecture:** Implements inheritance and polymorphism using an abstract/base `Vehiculo` class specialized into `Automovil` and `Motocicleta`.
* **Inventory & Collection Management:** Uses `OrderedCollection` inside `Concesionaria` to register, query, filter, and manage dealership vehicles.
* **Interactive Console / Dialog Menu:** Driven by `MenuConcesionaria` with `ChoicePrompter` dialogs and numeric/positive input validation helpers (`pedirNumeroPositivo`).
* **Business Metrics & Reporting:** Computes available stock (`vehiculosDisponibles`), average price of available vehicles (`precioPromedioDisponibles`), lowest-priced available vehicle (`vehiculoDisponibleDeMenorPrecio`), and insurance calculations.
* **UML System Modeling:** Designed alongside a UML Class Diagram created in **Enterprise Architect**.

---

## Class Structure

* **`Vehiculo`**: Base class storing common attributes (`patente`, `marca`, `modelo`, `anio`, `precio`, `kilometraje`, `estado`) and shared behavior.
* **`Automovil`**: Subclass of `Vehiculo` adding car-specific attributes (`puerta`, `baul` trunk capacity) and overridden polymorphic methods.
* **`Motocicleta`**: Subclass of `Vehiculo` adding motorcycle-specific specifications and behavior.
* **`Concesionaria`**: Core domain manager maintaining the vehicle collection and executing search, filtering, and statistical operations.
* **`MenuConcesionaria`**: Presentation/control layer handling user interaction, input validation, and menu workflows.

---

## How to Run

1. Open **Dolphin Smalltalk** (tested on Dolphin Smalltalk 7.2).
2. Open the **Class Hierarchy Browser** and file in (`File -> File In...`) each exported class file in order:
   * `Vehiculo.cls`
   * `Automovil.cls`
   * `Motocicleta.cls`
   * `Concesionaria.cls`
   * `MenuConcesionaria.cls`
3. Open a **Workspace**, type the startup expression for your menu (e.g., `MenuConcesionaria new iniciar.` — *adjust if your entry method uses a different selector*), select it, and press **Ctrl + E** (Evaluate).

---

## UML Class Diagram & Screenshots

*(Optional: upload your exported Enterprise Architect PNG diagram and a screenshot of the Transcript/prompts running into a `docs/` folder and uncomment the lines below)*

```markdown
![UML Class Diagram](docs/uml-class-diagram.png)
![Application Demo](docs/demo-transcript.png)
