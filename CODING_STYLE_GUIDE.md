# SetuChat Coding Style Guide & Architectural Conventions

> **Notice**: This document defines the strict coding guidelines, design patterns, and architectural rules for this project. All future code must adhere 100% to these standards.

---

## 1. Core Architectural Overview (Clean MVVM & Provider Only)

> **STRICT RULE**: The entire application MUST strictly follow the **MVVM (Model-View-ViewModel)** architectural pattern.  
> **SOLE STATE MANAGEMENT**: **Provider** (`provider: ^6.1.5+1`) is the **ONLY** state management solution to be used across the entire application.  
> ❌ **NEVER** use GetX controllers (`GetxController`, `.obs`, `Obx`), Bloc, Cubit, Riverpod, or any other state management library for application or UI logic.

### 📁 Established Feature Folder & File Structure
Every feature must follow the pre-established folder structure seen in `lib/features/`:

```text
lib/features/<feature_name>/
├── data/                         # Remote & Local DataSources
│   ├── <feature>_local_data_source.dart
│   └── <feature>_remote_data_source.dart
├── models/                       # Plain data models (JSON serialization)
│   ├── <feature>_request.dart
│   └── <feature>_response.dart
├── presentation/                 # UI Screens & Sub-widgets
│   ├── <screen>_screen.dart
│   └── widgets/                  # Feature-specific sub-widgets
│       └── <widget_name>.dart
├── repositories/                 # Abstract contracts & Implementations
│   └── <feature>_repository.dart
└── view_models/                  # ViewModels extending BaseViewModel
    └── <feature>_view_model.dart
```

### 🧱 Architectural Layer Responsibilities
- **Presentation Layer**: 
  - Screens (`StatelessWidget`) wrapping `ChangeNotifierProvider<ViewModel>`.
  - Content views using `context.watch<ViewModel>()` for reactive UI state.
  - Action triggers using `context.read<ViewModel>()`.
- **ViewModel Layer**:
  - Extends `BaseViewModel`.
  - Manages controllers, flags, input validation, and asynchronous calls to repositories.
  - Automatically handles `ViewState` (`idle`, `busy`, `error`, `success`) with disposed-safety guards.
- **Data & Repository Layer**:
  - Repositories abstract and coordinate `RemoteDataSource` (API client) and `LocalDataSource` (`GetStorage`).
- **Dependency Injection**:
  - Managed globally via `GetIt` (`locator`) inside `lib/helpers/di.dart`.
  - Storage accessed globally via `appData`.

---

## 2. Spacing & Layout Rules (Strict: NO Raw `SizedBox` for Spacing)

### ❌ NEVER DO:
```dart
// FORBIDDEN
SizedBox(height: 20);
SizedBox(width: 16);
```

###  ALWAYS DO:
Always use `UIHelper` from `lib/helpers/ui_helpers.dart` with `flutter_screenutil` extensions:
```dart
// Vertical Spacing
UIHelper.verticalSpace(24.h);
UIHelper.verticalSpace(16.h);
UIHelper.verticalSpaceSmall;
UIHelper.verticalSpaceMedium;

// Horizontal Spacing
UIHelper.horizontalSpace(16.w);
UIHelper.horizontalSpace(12.w);
UIHelper.horizontalSpaceSmall;
UIHelper.horizontalSpaceMedium;
```

### ScreenUtil Dimensions:
- **Heights**: Always use `.h` (e.g. `height: 48.h`, `verticalSpace(20.h)`)
- **Widths**: Always use `.w` (e.g. `width: 80.w`, `horizontalSpace(12.w)`)
- **Font Sizes**: Always use `.sp` (e.g. `16.sp`, `14.sp`, `20.sp`)
- **Border Radii & Icon Sizes**: Always use `.r` or `.sp` (e.g. `BorderRadius.circular(14.r)`, `size: 20.sp`)
- **Padding**: Always use responsive units:
  ```dart
  EdgeInsets.symmetric(horizontal: 24.w, vertical: 20.h)
  EdgeInsets.all(16.r)
  ```

---

## 3. Routing & Navigation Rules

### ❌ NEVER DO:
```dart
// FORBIDDEN
Navigator.of(context).push(...);
Navigator.pushNamed(context, '/my_route');
```

### 🚀 Mandatory Smooth Navigation & Keyboard-Safe Transition Rules (Must Follow On Every Screen Design)

> **STRICT RULE**: Every screen MUST deliver buttery-smooth, 60/120 FPS navigation and instantaneous back responsiveness. The user must NEVER experience a "laggy feel" or transition hesitation.

1. **Snappy Route Transitions with Instant Responsiveness**:
   - All screen routes registered in `RouteGenerator` use `_FadedTransitionRoute` with snappy durations (200ms forward, 180ms reverse).
   - **Curves**: Always use `Curves.easeOutQuad` (or `Curves.easeOutCubic`) for **BOTH** forward and reverse transitions.
   - ❌ **NEVER** use `Curves.easeIn...` on reverse/pop transitions! An `easeIn` reverse curve starts with near-zero velocity, causing an ~80-100ms frozen delay after tapping "Back" before motion begins, creating an unmistakable "laggy feel".
   - ❌ **NEVER** stack heavy multi-layer nested slide + fade transforms that force multiple offscreen `saveLayer` GPU passes on every frame.

2. **Automatic Keyboard Dismissal Before Navigation**:
   - `NavigationService` globally dismisses keyboard focus (`FocusManager.instance.primaryFocus?.unfocus()`) on all methods (`navigateTo`, `goBack`, `navigateToReplacement`, `navigateToReplacementUntil`, `popAndReplace`).
   - In screen handlers (buttons, back arrows), always ensure focus is cleared so the OS soft keyboard never animates concurrently with the route transition, which causes severe viewport layout thrash and dropped frames.

3. **No `autofocus: true` on Entering Screens**:
   - ❌ **NEVER** set `autofocus: true` on `TextFormField`, `TextField`, or `Pinput` on screens that enter via route navigation. Auto-focusing forces the soft keyboard to launch mid-transition, resizing the screen and ruining transition smoothness.

4. **Precache All Assets in `SplashScreen`**:
   - Every illustration, 3D badge, and background glow image must be precached in `SplashScreen.didChangeDependencies()` using `ResizeImage(...)` (e.g. `width: 500-600`). This ensures zero decode delays when the screen first renders.

---

## 4. Typography Rules (`TextFontStyle` & Poppins Primary Font)

> **PRIMARY FONT**: **Poppins** is the primary font across the application.  
> It is configured in `pubspec.yaml`, generated via `Assets.fonts.poppins`, and set globally on `ThemeData(fontFamily: 'Poppins')`.

### ❌ NEVER DO:
```dart
// FORBIDDEN
Text('Hello', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold));
```

###  ALWAYS DO:
Use predefined styles from `lib/constants/text_font_style.dart`.
Naming Convention: `headline<fontSize>w<fontWeight>c<HexColor><FontFamily>`
- Example: `TextFontStyle.headline14w500c303030Poppins`
- Example: `TextFontStyle.headline16w600c303030Poppins`
- Example: `TextFontStyle.headline24w700c303030Poppins`

When you need slight modifications (such as overriding color or size), use `.copyWith()`:
```dart
Text(
  "Sign In",
  style: TextFontStyle.headline16w600c303030Poppins.copyWith(
    color: Colors.white,
  ),
)
```

---

## 5. Colors & Assets Rules (`flutter_gen` & `SvgPicture`)

### ❌ NEVER DO:
```dart
// FORBIDDEN
Color(0xFF6E0B08); // Raw hex in widgets
Image.asset('assets/icons/add.png'); // Hardcoded strings
```

###  ALWAYS DO:
1. **Colors**: Always use `AppColors` from `lib/gen/colors.gen.dart`:
   ```dart
   AppColors.allPrimaryColor
   AppColors.scaffoldColor
   AppColors.c303030
   AppColors.cADADAD
   AppColors.c000000
   ```
2. **SVG Vector Icons**: Always use `SvgPicture.asset` with `Assets.icons.<name>`:
   ```dart
   SvgPicture.asset(
     Assets.icons.addIconBlue,
     width: 20.w,
     height: 20.h,
   )
   ```
3. **Images & Fonts**: Access via generated assets:
   ```dart
   Assets.images.<imageName>
   Assets.fonts.inter
   ```

---

## 6. Widget Architecture & Component Reusability

### Core Principles:
1. **Common Reusable Components** live in `lib/common/`:
   - `CustomButton`: Flexible button taking `btnName`, `onTap`, `bgColor`, `boderColor`, `borderRadius`, `textStyle`, `height`, `width`.
   - `CustomFormField`: Universal input taking `controller`, `hintText`, `labelText`, `prefixIcon`, `suffixIcon`, `isObscure`, `validator`, etc.
   - `AGContainer`: Apple / Google social login container.
   - `CustomToast`: Accessible via `ToastUtil.showSuccessMessage` / `ToastUtil.showErrorMessage`.
2. **High Parameterization & Repeated Call Pattern ("বার বার কল করে ভ্যালু বসিয়ে ব্যবহার করা")**:
   - Build focused, reusable widget components or private helper methods (e.g. `_sessionRow(...)`, `_layerCard(...)`, `OnboardItem(...)`).
   - Call the same widget repeatedly by passing different values to keep screens declarative, clean, and DRY (Don't Repeat Yourself).

---

## 7. Standard Screen Template (Reference Implementation)

Every screen follows this exact structure:

```dart
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import '../../../../common/custom_button.dart';
import '../../../../common/custom_form_field.dart';
import '../../../../constants/text_font_style.dart';
import '../../../../gen/colors.gen.dart';
import '../../../../helpers/all_routes.dart';
import '../../../../helpers/di.dart';
import '../../../../helpers/navigation_service.dart';
import '../../../../helpers/ui_helpers.dart';
import '../repositories/auth_repository.dart';
import '../view_models/signin_view_model.dart';

class SigninScreen extends StatelessWidget {
  const SigninScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider<SigninViewModel>(
      create: (_) => SigninViewModel(authRepository: locator<AuthRepository>()),
      child: const _SigninViewContent(),
    );
  }
}

class _SigninViewContent extends StatelessWidget {
  const _SigninViewContent();

  @override
  Widget build(BuildContext context) {
    final viewModel = context.watch<SigninViewModel>();

    return Scaffold(
      backgroundColor: AppColors.scaffoldColor,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 20.h),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              UIHelper.verticalSpace(20.h),
              Text(
                "Welcome Back!",
                style: TextFontStyle.headline24w700c303030Inter,
              ),
              UIHelper.verticalSpace(8.h),
              Text(
                "Sign in to continue to your account",
                style: TextFontStyle.headline14w500c303030Inter,
              ),
              UIHelper.verticalSpace(32.h),

              // Form fields
              CustomFormField(
                controller: viewModel.emailController,
                hintText: "Enter your email",
                inputType: TextInputType.emailAddress,
              ),
              UIHelper.verticalSpace(20.h),

              // Button
              CustomButton(
                width: double.infinity,
                height: 48.h,
                borderRadius: 14.r,
                bgColor: AppColors.allPrimaryColor,
                btnName: viewModel.isBusy ? "Signing in..." : "Sign In",
                textStyle: TextFontStyle.headline16w600c303030Inter.copyWith(
                  color: Colors.white,
                ),
                onTap: viewModel.isBusy
                    ? null
                    : () async {
                        final success = await viewModel.signIn();
                        if (success) {
                          NavigationService.navigateToReplacement(Routes.homeScreen);
                        }
                      },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
```

---

## 8. Summary Checklist Before Submitting Code

| Area | Rule | Check |
|---|---|:---:|
| **Spacing** | Used `UIHelper.verticalSpace` / `horizontalSpace`? (NO `SizedBox`) |  |
| **Responsiveness** | Applied `.w`, `.h`, `.sp`, `.r` from `flutter_screenutil`? |  |
| **Navigation** | Used `NavigationService.navigateTo` & `Routes.<screen>`? (NO direct `Navigator`) |  |
| **Smooth Navigation** | Instant response (180ms/200ms `easeOutQuad`), zero keyboard fighting, no `autofocus` thrash, assets precached in `SplashScreen`? |  |
| **Typography** | Used `TextFontStyle.headline...`? |  |
| **Colors** | Used `AppColors.<color>`? (NO raw hex codes in widgets) |  |
| **Icons** | Used `SvgPicture.asset(Assets.icons.<iconName>)` for SVG vectors? |  |
| **Architecture** | Followed Clean MVVM matching `lib/features/<feature>/` folder structure? |  |
| **State Management** | Used **Provider ONLY** (`ChangeNotifierProvider`, `BaseViewModel`, `context.watch/read`)? (NO GetX/Bloc) |  |
| **Dependency Injection** | Registered in `helpers/di.dart` via `locator`? |  |
| **Responsiveness** | No hardcoded fixed heights/widths causing overflow on small/large devices? |  |

---

## 9. Responsive Layout & Screen Flow Conventions

###  Strict Responsive Design:
1. **Never use rigid, hardcoded fixed heights/widths** that assume a single phone size (e.g. `height: 340.h` in a scrollless viewport).
2. **Use Flexible Layouts**: Combine `Expanded`, `Flexible`, `LayoutBuilder`, `FittedBox`, and `BoxFit.contain` so illustrations and content expand/contract fluidly across small phones (e.g. 320w / 640h), standard devices, foldables, and tablets.
3. **Text Scaling Safety**: Wrap prominent title lines in `FittedBox(fit: BoxFit.scaleDown)` to prevent accidental wrapping or vertical clipping on narrow viewports.

### 🚀 App Lifecycle & Screen Navigation Flow:
```text
App Launch -> SplashScreen (Logo centered, #051017 bg, 2.2s display)
                 ↓ (Animated Transition)
             Loading Check
             ├── Not Authenticated ➔ OnboardingScreen (1/3 -> 2/3 -> 3/3 -> Get Started)
             │                          ↓
             │                      SigninScreen
             └── Authenticated     ➔ HomeScreen
```

