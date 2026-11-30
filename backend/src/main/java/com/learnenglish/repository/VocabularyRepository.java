package com.learnenglish.repository;

import com.learnenglish.model.VocabularyEntry;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.util.List;

@Repository
public interface VocabularyRepository extends JpaRepository<VocabularyEntry, Long> {

    List<VocabularyEntry> findByCategoryIsNotNullOrderByCategoryAscSubcategoryAscSortOrderAsc();
}
