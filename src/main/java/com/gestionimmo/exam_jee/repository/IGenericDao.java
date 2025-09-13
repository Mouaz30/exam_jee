package com.gestionimmo.exam_jee.repository;

import com.gestionimmo.exam_jee.model.ContratLocation;

import java.util.List;

public interface IGenericDao<T, ID> {
    List<T> getAll();
    T getById(ID id);
    void add(T t);
    void update(T t);
    void delete(ID id);
    List<T> search(String keyword);

    ContratLocation findById(Long id);
}
