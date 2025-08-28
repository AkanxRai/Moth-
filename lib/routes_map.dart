import 'package:ui_clone/pages/send_money_bank_transfer.dart';
import 'package:ui_clone/pages/cards_create.dart';
import 'package:ui_clone/pages/cards_create_continue.dart';
import 'package:ui_clone/pages/cards_page.dart';
import 'package:ui_clone/pages/confirm_tansaction.dart';
import 'package:ui_clone/pages/create_account.dart';
import 'package:ui_clone/pages/create_account_finish.dart';
import 'package:ui_clone/pages/create_moth_pin.dart';
import 'package:ui_clone/pages/custom_link_request.dart';
import 'package:ui_clone/pages/edit_profile.dart';
import 'package:ui_clone/pages/enter_moth_pin.dart';
import 'package:ui_clone/pages/faq.dart';
import 'package:ui_clone/pages/home_page.dart';
import 'package:ui_clone/pages/moth_users.dart';
import 'package:ui_clone/pages/notif_detail.dart';
import 'package:ui_clone/pages/notification.dart';
import 'package:ui_clone/pages/profile_page.dart';
import 'package:ui_clone/pages/request_money.dart';
import 'package:ui_clone/pages/request_money_moth_users.dart';
import 'package:ui_clone/pages/request_moth_user_money.dart';
import 'package:ui_clone/pages/send_successful.dart';
import 'package:ui_clone/pages/send_money_enter_pin.dart';
import 'package:ui_clone/pages/fund_wallet.dart';
import 'package:ui_clone/pages/history_page.dart';
import 'package:ui_clone/pages/map.dart';
import 'package:ui_clone/pages/send_money.dart';
import 'package:ui_clone/pages/send_money_confirmation.dart';
import 'package:ui_clone/pages/sign_in.dart';
import 'package:ui_clone/pages/splash_screen.dart';
import 'package:ui_clone/pages/swap_confirm_transaction.dart';
import 'package:ui_clone/pages/swap_home.dart';
import 'package:ui_clone/pages/user_send_money.dart';
import 'package:ui_clone/pages/user_send_money_confirmation.dart';
import 'package:ui_clone/pages/verify_email.dart';
import 'package:ui_clone/pages/withdraw_bank.dart';
import 'package:ui_clone/pages/withdraw_bank_confirm.dart';
import 'package:ui_clone/pages/withdraw_home.dart';
import 'package:ui_clone/pages/withdraw_qr.dart';
import 'package:ui_clone/pages/withdraw_qr_confirm.dart';
import 'package:ui_clone/pages/withdraw_qr_process.dart';

final routes = {
  '/home': (context) => const HomePage(),
  '/cards': (context) => const CardsPage(),
  '/profile': (context) => const ProfilePage(),
  '/history': (context) => const HistoryPage(),
  '/fund_wallet': (context) => const FundWallet(),
  '/map': (context) => const MapPage(),
  '/confirm_transaction': (context) => const ConfirmTransaction(),
  '/send_money': (context) => const SendMoney(),
  '/request_money': (context) => const RequestMoney(),
  '/bank_transfer': (context) => const BankTransfer(),
  '/enter_pin': (context) => const EnterPin(),
  '/send_money_confirmation': (context) => const SendMoneyConfirmation(),
  '/send_successful': (context) => const SendSuccessful(),
  '/moth_users': (context) => const MothUsers(),
  '/user_send_money': (context) => const UserSendMoney(),
  '/user_send_money_confirmation': (context) =>
      const UserSendMoneyConfirmation(),
  '/request_money_moth_users': (context) => const RequestMoneyMothUsers(),
  '/request_moth_user_money': (context) => const RequestMothUserMoney(),
  '/custom_link_request': (context) => const CustomLinkRequest(),
  '/swap_home': (context) => const SwapHome(),
  '/swap_confirm_transaction': (context) => const SwapConfirmTransaction(),
  '/withdraw_home': (context) => const WithdrawHome(),
  '/withdraw_bank': (context) => const WithdrawBank(),
  '/withdraw_bank_confirm': (context) => const WithdrawBankConfirm(),
  '/withdraw_qr': (context) => const WithdrawQr(),
  '/withdraw_qr_confirm': (context) => const WithdrawQrConfirm(),
  '/withdraw_qr_process': (context) => const WithdrawQrProcess(),
  '/profile_page': (context) => ProfilePage(),
  '/edit_profile': (context) => const EditProfile(),
  '/cards_create': (context) => const CardsCreate(),
  '/cards_create_continue': (context) => const CardsCreateContinue(),
  '/faq': (context) => const Faq(),
  '/notification': (context) => const Notification(),
  '/notif_detail': (context) => const NotifDetail(),
  '/splash_screen': (context) => const SplashScreen(),
  '/sign_in': (context) => const SignIn(),
  '/create_account': (context) => const CreateAccount(),
  '/verify_email': (context) => const VerifyEmail(),
  '/create_account_finish': (context) => const CreateAccountFinish(),
  '/create_moth_pin': (context) => const CreateMothPin(),
  '/enter_moth_pin': (context) => const EnterMothPin(),
};
