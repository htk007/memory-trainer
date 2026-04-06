import vibrator from '@ohos.vibrator';

export class VibratorUtil {
  public static vibrateSuccess(): void {
    try {
      vibrator.startVibration({
        type: 'time',
        duration: 50,
      }, {
        id: 0,
        usage: 'alarm'
      }, (error) => {
        if (error) {
          console.error(`Failed to start success vibration. Code: ${error.code}, message: ${error.message}`);
        }
      });
    } catch (err) {
      console.error(`Exception starting success vibration. Code: ${err.code}, message: ${err.message}`);
    }
  }

  public static vibrateError(): void {
    try {
      vibrator.startVibration({
        type: 'time',
        duration: 200,
      }, {
        id: 0,
        usage: 'alarm'
      }, (error) => {
        if (error) {
          console.error(`Failed to start error vibration. Code: ${error.code}, message: ${error.message}`);
        }
      });
    } catch (err) {
      console.error(`Exception starting error vibration. Code: ${err.code}, message: ${err.message}`);
    }
  }
}
