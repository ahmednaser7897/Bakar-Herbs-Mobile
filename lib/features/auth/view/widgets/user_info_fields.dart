import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:bakar_herbs/core/app_validation.dart';
import 'package:bakar_herbs/core/helpers/format_helper.dart';
import 'package:bakar_herbs/features/auth/data/enums/gender.dart';
import 'package:bakar_herbs/features/auth/data/model/user_model.dart';
import 'package:bakar_herbs/features/auth/view/widgets/user_picture_field.dart';
import 'package:bakar_herbs/features/componnents/app_date_field.dart';
import 'package:bakar_herbs/features/componnents/custom_selection_menu.dart';
import 'package:bakar_herbs/features/componnents/custom_text_field.dart';

// What is written in UserInfoFields. The screen makes it and disposes it
class UserInfoForm {
  final TextEditingController name;
  final TextEditingController phone;
  final TextEditingController email;
  final TextEditingController bio;
  String? imageUrl;
  Gender? gender;
  String? birthDate;

  UserInfoForm([UserModel? user])
    : name = TextEditingController(text: user?.name),
      phone = TextEditingController(text: user?.phoneNumber),
      email = TextEditingController(text: user?.email),
      bio = TextEditingController(text: user?.bio),
      imageUrl = user?.imageUrl,
      gender = user?.gender,
      birthDate = user?.birthDate;

  UserRequest toRequest({String? password}) {
    String? text(TextEditingController controller) =>
        controller.text.trim().isEmpty ? null : controller.text.trim();
    return UserRequest(
      name: name.text.trim(),
      phone: FormatHelper.englishDigits(phone.text.trim()),
      password: password,
      email: text(email),
      imageUrl: imageUrl,
      gender: gender,
      birthDate: birthDate,
      bio: text(bio),
    );
  }

  void dispose() {
    name.dispose();
    phone.dispose();
    email.dispose();
    bio.dispose();
  }
}

// The main details of a user, for "my account" and "add a user"
class UserInfoFields extends StatefulWidget {
  final UserInfoForm form;
  // Shown after the mobile number, for the password of a new user
  final Widget? afterPhone;
  const UserInfoFields({super.key, required this.form, this.afterPhone});

  @override
  State<UserInfoFields> createState() => _UserInfoFieldsState();
}

class _UserInfoFieldsState extends State<UserInfoFields> {
  @override
  Widget build(BuildContext context) {
    final form = widget.form;
    const space = SizedBox(height: 14);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        UserPictureField(
          imageUrl: form.imageUrl,
          name: form.name.text,
          onChanged: (path) => setState(() => form.imageUrl = path),
        ),
        space,
        CustomTextField(
          controller: form.name,
          hint: 'Name'.tr(),
          validator: Validations.normalValidation,
        ),
        space,
        CustomTextField(
          controller: form.phone,
          hint: 'Mobile number'.tr(),
          type: TextInputType.phone,
          validator: Validations.phoneValidation,
        ),
        if (widget.afterPhone != null) ...[space, widget.afterPhone!],
        space,
        CustomTextField(
          controller: form.email,
          hint: 'Email (optional)'.tr(),
          type: TextInputType.emailAddress,
          validator: Validations.optionalEmailValidation,
        ),
        space,
        CustomSelectionMenu<Gender>(
          label: 'Gender (optional)',
          items: Gender.values,
          value: form.gender,
          itemToString: (gender) => gender.title,
          onChanged: (gender) => setState(() => form.gender = gender),
        ),
        space,
        AppDateField(
          label: 'Birth date (optional)'.tr(),
          value: form.birthDate,
          isRequired: false,
          isBirthDate: true,
          firstDate: DateTime(1920),
          onChanged: (date) => setState(() => form.birthDate = date),
        ),
        space,
        CustomTextField(
          controller: form.bio,
          hint: 'About (optional)'.tr(),
          max: 4,
          min: 2,
          maxLength: 500,
        ),
      ],
    );
  }
}
