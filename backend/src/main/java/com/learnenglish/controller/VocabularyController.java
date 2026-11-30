package com.learnenglish.controller;

import com.learnenglish.model.VocabularyEntry;
import com.learnenglish.repository.VocabularyRepository;
import org.springframework.web.bind.annotation.*;

import java.util.*;

@RestController
@RequestMapping("/vocabulary")
public class VocabularyController {

    private static final Map<String, String[]> CATEGORY_META = new LinkedHashMap<>();

    static {
        CATEGORY_META.put("numbers",    new String[]{"Numbers", "🔢"});
        CATEGORY_META.put("days-months", new String[]{"Days & Months", "📅"});
    }

    private final VocabularyRepository repo;

    public VocabularyController(VocabularyRepository repo) {
        this.repo = repo;
    }

    @GetMapping("/categories")
    public List<Map<String, Object>> getCategories() {
        List<VocabularyEntry> all = repo.findByCategoryIsNotNullOrderByCategoryAscSubcategoryAscSortOrderAsc();

        // group: category → subcategory → entries
        Map<String, Map<String, List<Map<String, Object>>>> grouped = new LinkedHashMap<>();

        for (VocabularyEntry e : all) {
            grouped
                .computeIfAbsent(e.getCategory(), k -> new LinkedHashMap<>())
                .computeIfAbsent(e.getSubcategory() != null ? e.getSubcategory() : "", k -> new ArrayList<>())
                .add(entryDto(e));
        }

        List<Map<String, Object>> result = new ArrayList<>();

        // preserve the defined display order
        for (Map.Entry<String, String[]> meta : CATEGORY_META.entrySet()) {
            String catId = meta.getKey();
            if (!grouped.containsKey(catId)) continue;

            Map<String, List<Map<String, Object>>> subMap = grouped.get(catId);

            List<Map<String, Object>> subcategories = new ArrayList<>();
            for (Map.Entry<String, List<Map<String, Object>>> sub : subMap.entrySet()) {
                Map<String, Object> subDto = new LinkedHashMap<>();
                subDto.put("title", sub.getKey());
                subDto.put("entries", sub.getValue());
                subcategories.add(subDto);
            }

            Map<String, Object> catDto = new LinkedHashMap<>();
            catDto.put("id", catId);
            catDto.put("title", meta.getValue()[0]);
            catDto.put("icon", meta.getValue()[1]);
            catDto.put("subcategories", subcategories);
            result.add(catDto);
        }

        return result;
    }

    private Map<String, Object> entryDto(VocabularyEntry e) {
        Map<String, Object> dto = new LinkedHashMap<>();
        dto.put("id", e.getId());
        dto.put("word", e.getWord());
        dto.put("ipa", e.getIpa());
        dto.put("translation", e.getTranslation());
        dto.put("examples", e.getExamples() != null ? e.getExamples() : List.of());
        return dto;
    }
}
