SOURDOUGH LAB - FOLDER STRUCTURE
=====================================

lib/
├── config/
│   ├── firebase_config.dart
│   ├── hive_config.dart
│   ├── router_config.dart
│   └── theme_config.dart
│
├── core/
│   ├── constants/
│   │   ├── app_constants.dart
│   │   ├── firestore_constants.dart
│   │   ├── text_constants.dart
│   │   └── validation_constants.dart
│   │
│   ├── di/
│   │   └── service_locator.dart
│   │
│   ├── error/
│   │   ├── exception.dart
│   │   └── failure.dart
│   │
│   ├── extensions/
│   │   ├── build_context_ext.dart
│   │   ├── date_time_ext.dart
│   │   ├── string_ext.dart
│   │   └── widget_ext.dart
│   │
│   ├── network/
│   │   └── dio_client.dart
│   │
│   ├── utils/
│   │   ├── app_logger.dart
│   │   ├── app_validator.dart
│   │   ├── assets_helper.dart
│   │   ├── date_time_helper.dart
│   │   └── notification_helper.dart
│   │
│   └── widgets/
│       ├── app_bar/
│       │   ├── custom_app_bar.dart
│       │   └── back_app_bar.dart
│       │
│       ├── buttons/
│       │   ├── primary_button.dart
│       │   ├── secondary_button.dart
│       │   └── social_button.dart
│       │
│       ├── dialogs/
│       │   ├── loading_dialog.dart
│       │   ├── success_dialog.dart
│       │   └── error_dialog.dart
│       │
│       ├── inputs/
│       │   ├── text_input_field.dart
│       │   ├── email_input_field.dart
│       │   └── password_input_field.dart
│       │
│       ├── cards/
│       │   ├── recipe_card.dart
│       │   ├── journal_card.dart
│       │   └── community_post_card.dart
│       │
│       └── loading/
│           ├── app_loading.dart
│           └── skeleton_loader.dart
│
├── data/
│   ├── datasources/
│   │   ├── local/
│   │   │   ├── local_data_source.dart
│   │   │   └── hive_local_data_source.dart
│   │   │
│   │   └── remote/
│   │       ├── firebase_auth_source.dart
│   │       ├── firestore_source.dart
│   │       └── firebase_storage_source.dart
│   │
│   ├── models/
│   │   ├── user_model.dart
│   │   ├── recipe_model.dart
│   │   ├── community_post_model.dart
│   │   ├── journal_model.dart
│   │   ├── starter_model.dart
│   │   ├── comment_model.dart
│   │   ├── notification_model.dart
│   │   └── mapper.dart
│   │
│   └── repositories/
│       ├── auth_repository.dart
│       ├── recipe_repository.dart
│       ├── community_repository.dart
│       ├── journal_repository.dart
│       ├── starter_repository.dart
│       └── user_repository.dart
│
├── domain/
│   ├── entities/
│   │   ├── user_entity.dart
│   │   ├── recipe_entity.dart
│   │   ├── community_post_entity.dart
│   │   ├── journal_entity.dart
│   │   ├── starter_entity.dart
│   │   ├── comment_entity.dart
│   │   └── notification_entity.dart
│   │
│   └── repositories/
│       ├── auth_repository.dart
│       ├── recipe_repository.dart
│       ├── community_repository.dart
│       ├── journal_repository.dart
│       ├── starter_repository.dart
│       └── user_repository.dart
│
├── presentation/
│   ├── providers/
│   │   ├── app_providers.dart
│   │   ├── auth_providers.dart
│   │   ├── recipe_providers.dart
│   │   ├── community_providers.dart
│   │   ├── journal_providers.dart
│   │   ├── starter_providers.dart
│   │   ├── user_providers.dart
│   │   └── cache_providers.dart
│   │
│   ├── pages/
│   │   ├── splash/
│   │   │   ├── splash_page.dart
│   │   │   └── splash_provider.dart
│   │   │
│   │   ├── auth/
│   │   │   ├── login/
│   │   │   ├── register/
│   │   │   ├── forgot_password/
│   │   │   └── auth_providers.dart
│   │   │
│   │   ├── home/
│   │   │   ├── home_page.dart
│   │   │   ├── home_provider.dart
│   │   │   └── widgets/
│   │   │
│   │   ├── recipe/
│   │   │   ├── recipe_list/
│   │   │   ├── recipe_detail/
│   │   │   ├── recipe_category/
│   │   │   └── recipe_provider.dart
│   │   │
│   │   ├── calculator/
│   │   │   ├── baker_percentage/
│   │   │   ├── hydration/
│   │   │   └── calculator_provider.dart
│   │   │
│   │   ├── starter_tracker/
│   │   │   ├── starter_list/
│   │   │   ├── starter_detail/
│   │   │   ├── add_starter/
│   │   │   └── starter_provider.dart
│   │   │
│   │   ├── fermentation_timer/
│   │   │   ├── timer_page.dart
│   │   │   └── timer_provider.dart
│   │   │
│   │   ├── journal/
│   │   │   ├── journal_list/
│   │   │   ├── journal_detail/
│   │   │   ├── add_journal/
│   │   │   └── journal_provider.dart
│   │   │
│   │   ├── community/
│   │   │   ├── feed/
│   │   │   ├── create_post/
│   │   │   ├── post_detail/
│   │   │   ├── user_profile/
│   │   │   └── community_provider.dart
│   │   │
│   │   ├── profile/
│   │   │   ├── my_profile/
│   │   │   ├── edit_profile/
│   │   │   ├── settings/
│   │   │   └── profile_provider.dart
│   │   │
│   │   └── onboarding/
│   │       ├── onboarding_page.dart
│   │       └── onboarding_provider.dart
│   │
│   ├── widgets/
│   │   └── (shared widgets as defined in core)
│   │
│   └── theme/
│       ├── app_colors.dart
│       ├── app_text_styles.dart
│       ├── app_theme.dart
│       └── app_spacing.dart
│
├── main.dart
└── main_development.dart

assets/
├── images/
├── icons/
└── animations/

test/
├── unit/
├── widget/
└── integration/

android/
ios/
web/

firebase.json
.firebaserc
.env
.env.development
