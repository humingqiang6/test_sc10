import { Pipe, PipeTransform } from '@angular/core';

@Pipe({
  name: 'dateFormat'
})
export class DateFormatPipe implements PipeTransform {
  transform(value: any, format: string = 'YYYY-MM-DD'): string {
    if (!value) {
      return '';
    }

    const date = new Date(value);

    // 检查是否为有效日期
    if (isNaN(date.getTime())) {
      return 'Invalid Date';
    }

    // 根据格式字符串格式化日期
    const year = date.getFullYear();
    const month = String(date.getMonth() + 1).padStart(2, '0');
    const day = String(date.getDate()).padStart(2, '0');
    const hours = String(date.getHours()).padStart(2, '0');
    const minutes = String(date.getMinutes()).padStart(2, '0');
    const seconds = String(date.getSeconds()).padStart(2, '0');

    // 支持的格式标记
    const formatMap: { [key: string]: string } = {
      'YYYY': year.toString(),
      'MM': month,
      'DD': day,
      'HH': hours,
      'mm': minutes,
      'ss': seconds
    };

    let formattedDate = format;
    for (const [token, replacement] of Object.entries(formatMap)) {
      formattedDate = formattedDate.replace(new RegExp(token, 'g'), replacement);
    }

    return formattedDate;
  }
}