# Hospital Bed Management System

## Academic Group Project

**Project Area:** Business Analysis & System Design  
**Project Type:** Academic Group Project

### Project Overview

This project focuses on analysing and designing a Hospital Bed Management System to support hospital staff in managing patient admissions, bed allocation, patient transfers and discharges.

The objective is to improve bed availability visibility, streamline hospital workflows and reduce manual coordination.

### Project Scope

- Patient Admission and Discharge Management
- Hospital Room and Bed Allocation
- Patient Transfer Between Wards
- Bed Availability Tracking
- Hospital Workflow Analysis

### Business Analysis Activities

- Identified key system requirements.
- Analysed patient admission and discharge workflows.
- Examined bed allocation and patient transfer processes.
- Considered business rules for room and bed availability.
- Identified opportunities to improve workflow efficiency.

### System Design

The proposed system considers the following bed statuses:

- Available
- Occupied
- Reserved
- Under Maintenance

The system design aims to prevent duplicate bed allocation and provide clearer visibility of bed availability.

### Project Objectives

1. Improve hospital bed allocation processes.
2. Support efficient patient admission and discharge workflows.
3. Improve visibility of available and occupied beds.
4. Reduce manual coordination between hospital departments.

### Skills Demonstrated

- Business Analysis
- Requirements Analysis
- Business Process Modelling
- System Design
- Workflow Analysis
- Problem Solving

### Project Status

Academic project – Business analysis and system design.


## Business Requirements

### 1. Functional Requirements

**FR-01 – Bed Availability**

The system must display the current status of each hospital bed, including Available, Occupied and Under Maintenance.

**FR-02 – Patient Admission**

The system must allow authorised staff to register patient admissions and allocate a suitable available bed.

**FR-03 – FIFO Waiting Queue**

When multiple patients are waiting for an available bed, the system must follow a First In, First Out (FIFO) allocation process, subject to clinically required priority exceptions.

**FR-04 – Previous Bed Allocation**

A readmitted patient may be assigned their previous bed only if it remains available and their position in the allocation queue permits it. Previous occupancy does not provide automatic priority.

**FR-05 – Temporary Diagnostic Absence**

When an admitted patient temporarily leaves their bed for an ultrasound, CT scan, X-ray or other diagnostic procedure, the bed must remain Occupied because it is still assigned to that patient.

**FR-06 – Patient Discharge**

When a patient is formally discharged, the system must update the bed status to Available, subject to any required cleaning or maintenance process.

**FR-07 – No Available Bed**

If the target ward has no suitable available beds, the system should support an alternative placement workflow, such as another clinically suitable ward or an approved waiting area, according to hospital policy.

**FR-08 – Patient Transfer**

The system must record patient transfers between wards and beds, including the previous location, new location and transfer date/time.

**FR-09 – Bed Information Popup**

Authorised staff should be able to view patient and bed information through a popup when selecting or hovering over a bed.

**FR-10 – Length of Stay**

The system should display the patient's length of stay based on their admission date and current date or discharge date.

**FR-11 – Transfer History**

The system should display relevant transfer history, including the ward and bed the patient transferred from and their current location.

### 2. Non-Functional Requirements

- **Security:** Patient information must only be accessible to authorised staff.
- **Privacy:** Patient data must be handled in accordance with applicable privacy requirements.
- **Usability:** The bed management interface should be clear and easy for hospital staff to use.
- **Accuracy:** Bed availability and patient allocation information must be kept accurate and up to date.
- **Performance:** Bed status and patient information should be retrieved without unnecessary delays.
- **Auditability:** Important admission, discharge, allocation and transfer activities should be traceable.

### 3. Business Rules

1. A bed assigned to an admitted patient remains Occupied even when the patient is temporarily away for diagnostic procedures.
2. A bed becomes Available only after the patient has been formally discharged and the bed is ready for allocation.
3. Waiting patients are allocated beds in FIFO order, subject to clinically necessary priority exceptions.
4. A returning patient does not automatically receive priority for their previous bed.
5. A previous bed can be allocated to a returning patient only if it is still available and the allocation queue permits it.
6. If the previous bed is no longer available, another suitable bed must be considered.
7. Patient transfers must be recorded so that previous and current ward locations can be reviewed.
8. Patient information must only be displayed to authorised users.

*Note: These requirements and rules represent the proposed design of an academic group project, not a deployed hospital system.*


## Use Case Diagram

The following diagram illustrates the main interactions between hospital staff and the proposed Hospital Bed Management System.

```mermaid
flowchart LR
    Admission["Admission Staff"]
    Ward["Ward Staff / Nurses"]
    Manager["Bed Manager"]
    Discharge["Discharge Staff"]

    subgraph System["Hospital Bed Management System"]
        UC1(["Register Patient Admission"])
        UC2(["Allocate Hospital Bed"])
        UC3(["View Bed Availability"])
        UC4(["View Patient Information"])
        UC5(["View Length of Stay"])
        UC6(["Record Patient Transfer"])
        UC7(["Manage Waiting Queue"])
        UC8(["Process Patient Discharge"])
        UC9(["Update Bed Status"])
        UC10(["View Transfer History"])
    end

    Admission --> UC1
    Admission --> UC2
    Admission --> UC7
    Admission --> UC3

    Ward --> UC3
    Ward --> UC4
    Ward --> UC5
    Ward --> UC6
    Ward --> UC10

    Manager --> UC3
    Manager --> UC7
    Manager --> UC9

    Discharge --> UC8
    Discharge --> UC9
```

*Note: This is a proposed high-level use case model for an academic group project. User roles and permissions would be confirmed during detailed system design.*

---

## Use Case Diagram

The diagram below illustrates how hospital staff interact with the proposed Hospital Bed Management System.

```mermaid
flowchart LR
    Admission["Admission Staff"]
    Nurse["Ward Staff / Nurses"]
    Manager["Bed Manager"]
    Discharge["Discharge Staff"]

    subgraph HMS["Hospital Bed Management System"]
        UC1(["Register Patient Admission"])
        UC2(["Allocate Hospital Bed"])
        UC3(["View Bed Availability"])
        UC4(["View Patient Information"])
        UC5(["View Length of Stay"])
        UC6(["Record Patient Transfer"])
        UC7(["Manage Waiting Queue"])
        UC8(["Process Patient Discharge"])
        UC9(["Update Bed Status"])
        UC10(["View Transfer History"])
    end

    Admission --> UC1
    Admission --> UC2
    Admission --> UC3
    Admission --> UC7

    Nurse --> UC3
    Nurse --> UC4
    Nurse --> UC5
    Nurse --> UC6
    Nurse --> UC10

    Manager --> UC3
    Manager --> UC7
    Manager --> UC9

    Discharge --> UC8
    Discharge --> UC9
```

*Note: This is a proposed high-level use case model. Staff roles and permissions would be confirmed during detailed system design.*

---

## Business Process Flow

The following workflow illustrates the proposed patient admission, bed allocation, transfer and discharge process.

```mermaid
flowchart TD
    A([Patient Arrives]) --> B[Register Patient]
    B --> C[Check Clinical Requirements]
    C --> D{Suitable Bed Available?}

    D -- Yes --> E[Check Waiting Queue]
    E --> F{Other Eligible Patients Waiting?}
    F -- Yes --> G[Allocate Bed to First Eligible Patient]
    F -- No --> H[Allocate Bed to Current Patient]
    G --> I[Update Bed Status to Occupied]
    H --> I

    D -- No --> J[Add Patient to Waiting Queue]
    J --> K[Consider Suitable Alternative Ward or Approved Waiting Area]
    K --> L[Monitor Bed Availability]
    L --> E

    I --> M{Patient Needs Ward Transfer?}
    M -- Yes --> N[Check Suitable Bed in Destination Ward]
    N --> O[Record Previous and New Ward/Bed]
    O --> P[Update Bed Allocation]
    P --> Q[Continue Patient Stay]
    M -- No --> Q

    Q --> R{Temporary Diagnostic Procedure?}
    R -- Yes --> S[Patient Leaves Bed Temporarily]
    S --> T[Keep Bed Status as Occupied]
    T --> Q
    R -- No --> U{Patient Discharged?}

    U -- No --> Q
    U -- Yes --> V[Complete Discharge]
    V --> W[Release Bed After Required Checks]
    W --> X[Update Bed Status to Available]
    X --> Y([Process Completed])
```

*Note: This is a conceptual workflow. Clinical suitability, emergency prioritisation, cleaning and bed-release procedures must follow hospital policy.*

---

## Database Design – Entity Relationship Diagram (ERD)

The proposed database structure supports patient admissions, bed allocation, ward management, waiting queues and patient transfer history.

```mermaid
erDiagram
    PATIENT ||--o{ ADMISSION : has
    WARD ||--o{ ROOM : contains
    ROOM ||--o{ BED : contains
    WARD ||--o{ ADMISSION : receives
    ADMISSION ||--o{ BED_ALLOCATION : assigned
    BED ||--o{ BED_ALLOCATION : allocated
    ADMISSION ||--o{ TRANSFER_HISTORY : records
    BED ||--o{ TRANSFER_HISTORY : source_bed
    BED ||--o{ TRANSFER_HISTORY : destination_bed
    ADMISSION ||--o| WAITING_QUEUE : enters

    PATIENT {
        int patient_id PK
        string patient_name
        date date_of_birth
        string contact_details
    }

    ADMISSION {
        int admission_id PK
        int patient_id FK
        int ward_id FK
        datetime admission_date
        datetime discharge_date
        string admission_status
    }

    WARD {
        int ward_id PK
        string ward_name
        string ward_type
    }

    ROOM {
        int room_id PK
        int ward_id FK
        string room_number
    }

    BED {
        int bed_id PK
        int room_id FK
        string bed_number
        string bed_status
    }

    BED_ALLOCATION {
        int allocation_id PK
        int admission_id FK
        int bed_id FK
        datetime allocation_start
        datetime allocation_end
    }

    TRANSFER_HISTORY {
        int transfer_id PK
        int admission_id FK
        int from_bed_id FK
        int to_bed_id FK
        datetime transfer_datetime
    }

    WAITING_QUEUE {
        int queue_id PK
        int admission_id FK
        datetime queue_entry_time
        int queue_position
        string queue_status
    }
```

### Database Design Considerations

- **Patient:** Stores basic patient information.
- **Admission:** Records each hospital admission and discharge.
- **Ward:** Stores hospital ward information.
- **Room:** Organises rooms within each ward.
- **Bed:** Stores individual bed details and current status.
- **Bed Allocation:** Maintains bed assignment history.
- **Transfer History:** Records movement between beds and wards.
- **Waiting Queue:** Supports FIFO bed allocation.

### Data Integrity Rules

1. Each patient can have multiple admission records over time.
2. Each bed belongs to one room, and each room belongs to one ward.
3. A bed must not have overlapping active allocations.
4. Previous bed allocations must be retained for historical tracking.
5. Waiting queue position must reflect registration order, subject to approved clinical priority exceptions.
6. Patient transfers must preserve the previous and destination bed references.
7. A bed assigned to an admitted patient remains Occupied during temporary diagnostic absence.

*Note: This ERD represents a proposed logical database design for an academic project. It is not a deployed production database.*
---

## Detailed Database Schema

The proposed database structure supports patient admissions, hospital ward management, bed allocation, patient transfers and waiting queue management.

### Entity Relationship Diagram (ERD)

```mermaid
erDiagram
    PATIENT ||--o{ ADMISSION : has
    WARD ||--o{ ROOM : contains
    ROOM ||--o{ BED : contains
    WARD ||--o{ ADMISSION : receives
    ADMISSION ||--o{ BED_ALLOCATION : assigned
    BED ||--o{ BED_ALLOCATION : allocated
    ADMISSION ||--o{ TRANSFER_HISTORY : records
    WARD ||--o{ TRANSFER_HISTORY : source
    WARD ||--o{ TRANSFER_HISTORY : destination
    ADMISSION ||--o| WAITING_QUEUE : enters

    PATIENT {
        int patient_id PK
        string first_name
        string last_name
        date date_of_birth
        string contact_number
    }

    ADMISSION {
        int admission_id PK
        int patient_id FK
        int ward_id FK
        datetime admission_date
        datetime discharge_date
        string admission_status
    }

    WARD {
        int ward_id PK
        string ward_name
        string department
    }

    ROOM {
        int room_id PK
        int ward_id FK
        string room_number
    }

    BED {
        int bed_id PK
        int room_id FK
        string bed_number
        string bed_status
    }

    BED_ALLOCATION {
        int allocation_id PK
        int admission_id FK
        int bed_id FK
        datetime allocation_start
        datetime allocation_end
    }

    TRANSFER_HISTORY {
        int transfer_id PK
        int admission_id FK
        int from_ward_id FK
        int to_ward_id FK
        datetime transfer_datetime
        string transfer_reason
    }

    WAITING_QUEUE {
        int queue_id PK
        int admission_id FK
        datetime queue_datetime
        int queue_position
        string queue_status
    }

---

## System Architecture Diagram

The proposed system follows a layered architecture to separate user interaction, business logic, data management and security controls.

### High-Level Architecture

```mermaid
flowchart TB
    subgraph PL["1. Presentation Layer"]
        A["Hospital Staff"]
        B["Web-Based Bed Management Dashboard"]
        A --> B
    end

    subgraph AL["2. Application Layer"]
        C["Authentication & Access Control"]
        D["Patient Admission Management"]
        E["Bed Allocation Engine"]
        F["Waiting Queue Management"]
        G["Patient Transfer Management"]
        H["Discharge Management"]

        C --> D
        C --> E
        C --> F
        C --> G
        C --> H
    end

    subgraph DL["3. Data Layer"]
        I[("Hospital Management Database")]
        J["Patient & Admission Records"]
        K["Ward, Room & Bed Records"]
        L["Bed Allocation Records"]
        M["Transfer History & Waiting Queue"]

        I --> J
        I --> K
        I --> L
        I --> M
    end

    subgraph SL["4. Security & Governance"]
        N["Role-Based Access Control"]
        O["Audit Logging"]
        P["Data Privacy & Protection"]
    end

    B --> C
    D --> I
    E --> I
    F --> I
    G --> I
    H --> I

    N -.-> C
    O -.-> AL
    P -.-> DL


