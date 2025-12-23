package com.crud;

import org.hibernate.Session;
import org.hibernate.cfg.Configuration;

public class StdDao {
	 
	public static boolean saveStd (Student e)
	{
		Session s = new Configuration().configure().buildSessionFactory().openSession();
		s.beginTransaction();
		s.save(e);
		s.beginTransaction().commit();
		return true;
	}
}
