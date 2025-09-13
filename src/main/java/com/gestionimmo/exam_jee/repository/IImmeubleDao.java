package com.gestionimmo.exam_jee.repository;

import java.util.List;

public interface IImmeubleDao<T, ID> {
    List<T> getAll();
    T getById(ID id);
    void add(T t);
    void update(T t);
    void delete(ID id);
    List<T> search(String keyword);
}
