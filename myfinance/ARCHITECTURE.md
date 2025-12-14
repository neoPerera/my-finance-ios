# MyFinance - Clean Architecture Documentation

## Architecture Overview

This project follows **Industrial iOS Clean Architecture** principles with clear separation of concerns across three main layers:

### Layer Structure

```
myfinance/
├── Domain/                    # Business Logic Layer (No Dependencies)
│   ├── Entities/             # Business Models
│   ├── UseCases/             # Business Logic (Interactors)
│   └── Repositories/         # Repository Protocols
│   └── Enums/                # Domain Enums (APIError, AuthError, ToastType)
│
├── Data/                      # Data Layer
│   ├── DTOs/                 # Data Transfer Objects
│   ├── Mappers/              # DTO to Entity Mappers
│   ├── DataSources/          # Remote & Local Data Sources
│   │   ├── Remote/           # API Data Sources
│   │   └── Local/            # Local Storage Data Sources
│   └── Repositories/         # Repository Implementations
│
├── Presentation/             # UI Layer
│   ├── Features/             # Feature-based organization
│   │   ├── Auth/
│   │   ├── Home/
│   │   ├── Dashboard/
│   │   ├── Profile/
│   │   └── Settings/
│   ├── Common/               # Shared UI Components
│   └── RootView.swift        # App Root View
│
└── Core/                     # Core Infrastructure
    ├── Network/              # Network Services
    ├── Storage/              # Storage Services
    ├── Utils/                # Utility Services
    └── DI/                   # Dependency Injection Container
```

## Naming Conventions

### Files
- **Entities**: PascalCase (e.g., `User.swift`, `AccountBalance.swift`)
- **Use Cases**: PascalCase with "UseCase" suffix (e.g., `LoginUseCase.swift`)
- **Repositories**: PascalCase with "Repository" suffix (e.g., `AuthRepository.swift`)
- **ViewModels**: PascalCase with "ViewModel" suffix (e.g., `LoginViewModel.swift`)
- **Views**: PascalCase with "View" suffix (e.g., `LoginView.swift`)
- **DTOs**: PascalCase with "DTO" suffix (e.g., `LoginResponseDTO.swift`)
- **Mappers**: PascalCase with "Mapper" suffix (e.g., `MenuItemMapper.swift`)

### Variables
- **Properties**: camelCase (e.g., `isLoading`, `accountName`)
- **Functions**: camelCase with verb prefix (e.g., `fetchMenu()`, `execute()`)
- **Constants**: camelCase or UPPER_SNAKE_CASE for global constants

### Classes/Structs
- **Entities**: PascalCase, singular (e.g., `User`, `AccountBalance`)
- **Use Cases**: PascalCase, descriptive (e.g., `LoginUseCase`, `FetchAccountBalancesUseCase`)
- **ViewModels**: PascalCase with "ViewModel" suffix
- **Repositories**: PascalCase with "Repository" suffix

## Dependency Flow

```
Presentation → Domain ← Data
     ↓           ↑        ↓
   Core ←────────┴────────┘
```

- **Domain**: No dependencies (pure Swift)
- **Data**: Depends on Domain and Core
- **Presentation**: Depends on Domain and Core
- **Core**: No business logic dependencies

## Key Components

### Domain Layer

#### Entities
- `User`: User entity with authentication info
- `AccountBalance`: Account balance entity
- `AccountExpense`: Account expense entity
- `MenuItem`: Menu item entity

#### Use Cases
- **Auth**:
  - `LoginUseCase`: Handles user login
  - `ValidateTokenUseCase`: Validates JWT token
  - `LogoutUseCase`: Handles user logout
- **Menu**:
  - `FetchMenuItemsUseCase`: Fetches menu items
- **Dashboard**:
  - `FetchAccountBalancesUseCase`: Fetches account balances
  - `FetchAccountExpensesUseCase`: Fetches account expenses

#### Repository Protocols
- `AuthRepositoryProtocol`: Authentication operations
- `MenuRepositoryProtocol`: Menu operations
- `DashboardRepositoryProtocol`: Dashboard operations

### Data Layer

#### DTOs
- `LoginResponseDTO`: Login API response
- `ValidateJWTResponseDTO`: JWT validation response
- `MenuItemDTO`: Menu item from API
- `AccountBalanceDTO`: Account balance from API
- `AccountExpenseDTO`: Account expense from API

#### Mappers
- `MenuItemMapper`: Converts `MenuItemDTO` → `MenuItem`
- `AccountBalanceMapper`: Converts `AccountBalanceDTO` → `AccountBalance`
- `AccountExpenseMapper`: Converts `AccountExpenseDTO` → `AccountExpense`

#### Data Sources
- **Remote**:
  - `AuthRemoteDataSource`: Authentication API calls
  - `MenuRemoteDataSource`: Menu API calls
  - `DashboardRemoteDataSource`: Dashboard API calls
- **Local**:
  - `TokenLocalDataSource`: Token storage operations

#### Repositories
- `AuthRepository`: Implements `AuthRepositoryProtocol`
- `MenuRepository`: Implements `MenuRepositoryProtocol`
- `DashboardRepository`: Implements `DashboardRepositoryProtocol`

### Presentation Layer

#### ViewModels
- `AuthViewModel`: Manages authentication state
- `LoginViewModel`: Handles login UI logic
- `HomeViewModel`: Manages home screen state
- `DashboardAccountBalanceViewModel`: Manages account balance display
- `DashboardAccountExpenseViewModel`: Manages expense display

#### Views
- **Auth**: `LoginView`
- **Home**: `HomeView`, `HomeContentView`, `HomeSidebarView`
- **Dashboard**: `DashboardView`, `DashboardAccountBalanceView`, `DashboardAccountExpenseView`
- **Common**: `SplashView`, `ToastView`, `NotFoundView`, `VisualEffectBlurView`

### Core Layer

#### Network
- `APIService`: HTTP client with error handling
- `NetworkMonitor`: Network connectivity monitoring

#### Storage
- `KeychainService`: Secure token storage

#### Utils
- `ToastService`: Toast notification service

#### Dependency Injection
- `DependencyContainer`: Centralized dependency injection container

## Data Flow Example

### Login Flow

1. **View** (`LoginView`) → calls `viewModel.login()`
2. **ViewModel** (`LoginViewModel`) → calls `loginUseCase.execute()`
3. **Use Case** (`LoginUseCase`) → calls `authRepository.login()`
4. **Repository** (`AuthRepository`) → calls `authRemoteDataSource.login()`
5. **Data Source** (`AuthRemoteDataSource`) → calls `apiService.post()`
6. **API Service** → Makes HTTP request
7. Response flows back through the layers
8. **Mapper** converts DTO → Entity
9. **Repository** saves token via `tokenLocalDataSource`
10. **ViewModel** updates UI state
11. **View** reflects changes

## Benefits of This Architecture

1. **Testability**: Each layer can be tested independently
2. **Maintainability**: Clear separation of concerns
3. **Scalability**: Easy to add new features
4. **Reusability**: Use cases and repositories can be reused
5. **Independence**: Domain layer is framework-agnostic
6. **Dependency Inversion**: High-level modules don't depend on low-level modules

## Migration Notes

### Old Structure (Deprecated)
- `Application/Viewmodels/` → Now in `Presentation/Features/*/ViewModels/`
- `Infrastructure/` → Split into `Data/` and `Core/`
- `Domain/DTOs/` → Moved to `Data/DTOs/`
- `Domain/Interfaces/` → Renamed to `Domain/Repositories/`

### Cleanup Required
The following old files can be removed after verification:
- `Application/Viewmodels/*`
- `Infrastructure/Network/APIService.swift` (old)
- `Infrastructure/Persistance/*` (old)
- `UI/Views/*` (old structure)
- `Domain/DTOs/*` (moved to Data)
- `Domain/Interfaces/*` (renamed to Repositories)

## Best Practices

1. **Always use Use Cases** for business logic, not ViewModels
2. **Keep ViewModels thin** - they should only handle UI state
3. **Use Mappers** to convert between DTOs and Entities
4. **Inject dependencies** through initializers, not singletons (except for Core services)
5. **Follow naming conventions** consistently
6. **Keep Domain layer pure** - no framework dependencies

