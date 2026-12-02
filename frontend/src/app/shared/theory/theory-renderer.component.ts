import {
  Component,
  ChangeDetectionStrategy,
  inject,
  input,
  computed
} from '@angular/core';
import { NgTemplateOutlet } from '@angular/common';
import { MarkdownParserService } from '../../core/services/markdown-parser.service';
import { TtsButtonComponent } from '../components/tts-button/tts-button.component';
import { MiniQuizComponent } from './mini-quiz/mini-quiz.component';
import { TheoryBlock, ParsedBlock } from '../../core/models';

export interface ParsedTheoryBlock {
  parsed: ParsedBlock[];
  parsedRu: ParsedBlock[] | null;
}

@Component({
  selector: 'app-theory-renderer',
  standalone: true,
  imports: [TtsButtonComponent, MiniQuizComponent, NgTemplateOutlet],
  templateUrl: './theory-renderer.component.html',
  styleUrl: './theory-renderer.component.scss',
  changeDetection: ChangeDetectionStrategy.OnPush
})
export class TheoryRendererComponent {
  readonly blocks = input.required<TheoryBlock[]>();

  private parser = inject(MarkdownParserService);

  protected parsedBlocks = computed<ParsedTheoryBlock[]>(() =>
    this.blocks().map(b => ({
      parsed: this.parseContent(b.content),
      parsedRu: b.contentRu ? this.parseContent(b.contentRu) : null
    }))
  );

  private parseContent(content: string): ParsedBlock[] {
    const c = content.trim();
    if (c.startsWith('[')) {
      try { return JSON.parse(c) as ParsedBlock[]; } catch { /* fall through */ }
    }
    return this.parser.parse(c);
  }
}
