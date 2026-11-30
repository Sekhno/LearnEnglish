import { Injectable } from '@angular/core';
import { HttpClient } from '@angular/common/http';
import { Observable } from 'rxjs';
import { VocabCategory } from '../models';

@Injectable({ providedIn: 'root' })
export class VocabularyService {
  constructor(private http: HttpClient) {}

  getCategories(): Observable<VocabCategory[]> {
    return this.http.get<VocabCategory[]>('/api/vocabulary/categories');
  }
}
