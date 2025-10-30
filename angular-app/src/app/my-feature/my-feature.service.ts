import { Injectable } from '@angular/core';

export interface FeatureData {
  id: number;
  title: string;
  description: string;
}

@Injectable({
  providedIn: 'root'
})
export class MyFeatureService {
  private data: FeatureData[] = [
    { id: 1, title: 'Feature 1', description: 'This is the first feature' },
    { id: 2, title: 'Feature 2', description: 'This is the second feature' },
    { id: 3, title: 'Feature 3', description: 'This is the third feature' }
  ];

  getData(): FeatureData[] {
    return this.data;
  }

  getDataById(id: number): FeatureData | undefined {
    return this.data.find(item => item.id === id);
  }

  addData(newData: Omit<FeatureData, 'id'>): FeatureData {
    const newId = Math.max(...this.data.map(item => item.id), 0) + 1;
    const newItem: FeatureData = { ...newData, id: newId };
    this.data.push(newItem);
    return newItem;
  }

  updateData(id: number, updatedData: Partial<FeatureData>): boolean {
    const index = this.data.findIndex(item => item.id === id);
    if (index !== -1) {
      this.data[index] = { ...this.data[index], ...updatedData };
      return true;
    }
    return false;
  }

  deleteData(id: number): boolean {
    const initialLength = this.data.length;
    this.data = this.data.filter(item => item.id !== id);
    return this.data.length !== initialLength;
  }
}