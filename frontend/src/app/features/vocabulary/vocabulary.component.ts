import { Component, OnInit, signal, computed } from '@angular/core';
import { RouterLink } from '@angular/router';
import { TtsButtonComponent } from '../../shared/components/tts-button/tts-button.component';
import { VocabularyService } from '../../core/services/vocabulary.service';
import { AuthService } from '../../core/services/auth.service';
import { VocabCategory, VocabCategoryEntry } from '../../core/models';

@Component({
  selector: 'app-vocabulary',
  standalone: true,
  imports: [RouterLink, TtsButtonComponent],
  templateUrl: './vocabulary.component.html',
  styleUrl: './vocabulary.component.scss'
})
export class VocabularyComponent implements OnInit {
  categories = signal<VocabCategory[]>([]);
  loading    = signal(true);
  error      = signal('');

  activeCategoryId = signal<string>('');
  expandedEntry    = signal<number | null>(null);

  activeCategory = computed<VocabCategory | null>(() => {
    const id = this.activeCategoryId();
    return this.categories().find(c => c.id === id) ?? null;
  });

  constructor(
    private vocabService: VocabularyService,
    public auth: AuthService
  ) {}

  ngOnInit(): void {
    this.vocabService.getCategories().subscribe({
      next: (data) => {
        this.categories.set(data);
        if (data.length) this.activeCategoryId.set(data[0].id);
        this.loading.set(false);
      },
      error: () => {
        this.error.set('Failed to load vocabulary.');
        this.loading.set(false);
      }
    });
  }

  selectCategory(id: string): void {
    this.activeCategoryId.set(id);
    this.expandedEntry.set(null);
  }

  toggleEntry(id: number): void {
    this.expandedEntry.set(this.expandedEntry() === id ? null : id);
  }

  totalWords(cat: VocabCategory): number {
    return cat.subcategories.reduce((sum, s) => sum + s.entries.length, 0);
  }
}
