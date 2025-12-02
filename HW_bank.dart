import 'dart:io';

void main() {
  int mony = 0;
  int day_Ammlia_num = 0;
  int day_Total_mony = 0;

  while (true) {
    showMenu_FUN();

    final choice = int.tryParse(stdin.readLineSync() ?? '');
    if (choice == null) {
      print('.ﺢﻟﺎﺻ ﺮﻴﻏ رﺎﻴﺘﺧﺍ \n');
      continue;
    }

    switch (choice) {
      case 1:
        print(showMony(mony));
        break;

      case 2:
        int amount = readInt(':عﺍﺪﻳﻹﺍ ﻎﻠﺒﻣ ﻞﺧﺩﺃ');
        String result = deposit(amount, mony);
        if (!result.startsWith('ﺮﻔﺻ') && !result.startsWith('خطـــأ')) {
          mony += amount; 
        }
        print(result);
        break;

      case 3:
        int amount = readInt(' :ﺐﺤﺴﻟﺍ ﻎﻠﺒﻣ ﻞﺧﺩﺃ ');
        String result = withdraw(amount, mony, day_Ammlia_num, day_Total_mony);
        if (result.startsWith(' :ﺐﺤﺴﻟﺍ ﻢﺗ') || result.startsWith('تـــم')) {
          mony -= amount;
          day_Ammlia_num += 1;
          day_Total_mony += amount;
        }
        print(result);
        break;

      case 4:
        print('-----.ﺞﻣﺎﻧﺮﺒﻟﺍ ءﺎﻬﻧﺇ ﻢﺗ -----');
        return;

      default:
        print(' .4 ﻰﻟﺇ 1 ﻦﻣ ﻢﻗﺭ رﺎﻴﺘﺧﺍ ءﺎﺟﺮﻟﺍ\n');
    }
  }
}

//! دالة عرض القائمة
void showMenu_FUN() {
  print("---------------------------------------");
  print('\n :ﺔﻤﺋﺎﻘﻟﺍ ﻦﻣ ﺔﻴﻠﻤﻌﻟﺍ ﻢﻗﺭ ﺮﺘﺧﺍ');
  print('1. (ﺪﻴﺻﺮﻟﺍ ضﺮﻋ)');
  print('2.عﺍﺪﻳﺇ');
  print('3.ﺐﺤﺳ');
  print('4.جﻭﺮﺧ');
  print("---------------------------------------");
  stdout.write(' --<كﺭﺎﻴﺧ ﺐﺘﻛﺍ ');
}

//! دالة عرض الرصيد
String showMony(int mony) {
  return ' :ﻲﻟﺎﺤﻟﺍ ﺪﻴﺻﺮﻟﺍ $mony \n';
}

//! دالة الإيداع
String deposit(int amount, int mony ) {
  if (amount <= 0) {
    return 'ﺮﻔﺻ ﻦﻣ ﺮﺒﻛﺃ نﻮﻜﻳ نﺃ ﺐﺠﻳ عﺍﺪﻳﻹﺍ.';
  }
  return ':ﺪﻳﺪﺠﻟﺍ ﺪﻴﺻﺮﻟﺍ .حﺎﺠﻨﺑ عﺍﺪﻳﻹﺍ ﻢﺗ  ${mony + amount}\n';
}

//! دالة عملية السحب مع التحقق
String withdraw(int amount, int mony, int day_Ammlia_num, int day_Total_mony) {
  const int max_Day_Sahab = 50000;
  const int max_Day_Total = 120000;
  const int max_Day_Ammlia = 3;

  if (amount <= 0) {
    return '❌ .ﺮﻔﺻ ﻦﻣ ﺮﺒﻛﺃ نﻮﻜﻳ نﺃ ﺐﺠﻳ ﻎﻠﺒﻤﻟﺍ';
  }
  if (day_Ammlia_num >= max_Day_Ammlia) {
    return '.تﺍﺮﻣ "3" ﻲﻣﻮﻴﻟﺍ ﺪﺤﻠﻟ لﻮﺻﻮﻟﺍ ﻢﺗ';
  }
  if (amount > max_Day_Sahab) {
    return '.000,05 ﻮﻫ ةﺪﺣﺍﻮﻟﺍ ةﺮﻤﻟﺍ ﻲﻓ ﺐﺤﺴﻠﻟ ﻎﻠﺒﻣ ﻰﺼﻗﺃ :ﺄﻄﺧ ';
  }
  if (day_Total_mony + amount > max_Day_Total) {
    return '-- 000,021 ﺐﺤﺴﻠﻟ ﻲﻣﻮﻴﻟﺍ ﺪﺤﻟﺍ تﺯﻭﺎﺠﺗ ﺪﻘﻟ --';
  }
  if (amount > mony) {
    return ': ﻮﻫ كﺪﻴﺻﺭ .كﺪﻴﺻﺭ ﻦﻣ ﺮﺒﻛﺃ ﻎﻠﺒﻣ ﺐﺤﺳ ﻦﻜﻤﻳﻻ :ﺄـــﻄﺧ ${mony}';
  }

  return ' :ﺐﺤﺴﻟﺍ ﻢﺗ $amount\n :ﻲﻘﺒﺘﻤﻟﺍ ﺪﻴﺻﺮﻟﺍ ${mony - amount}';
}

//! دالة قراءة رقم بشكل صحيح
int readInt(String prompt) {
  while (true) {
    stdout.write(prompt);
    final input = stdin.readLineSync();
    final value = int.tryParse(input ?? '');
    if (value != null) return value;
    print(' .ﺢﻴﺤﺻ ﻢﻗﺭ لﺎﺧﺩﺇ ءﺎﺟﺮﻟﺍ');
  }
}