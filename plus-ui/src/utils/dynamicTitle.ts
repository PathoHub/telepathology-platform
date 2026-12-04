import defaultSettings from '@/settings';
import { useSettingsStore } from '@/store/modules/settings';

const APP_TITLE = '远程病理会诊平台';

/**
 * 动态修改标题
 */
export const useDynamicTitle = () => {
  const settingsStore = useSettingsStore();
  if (settingsStore.dynamicTitle) {
    document.title = settingsStore.title + ' - ' + APP_TITLE;
  } else {
    document.title = defaultSettings.title as string;
  }
};
