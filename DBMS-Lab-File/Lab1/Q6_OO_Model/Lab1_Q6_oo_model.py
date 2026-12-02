# Lab 1 Q6: Object-Oriented Model (Encapsulation & Inheritance)
from datetime import date

class Person:
    def __init__(self, person_id: int, name: str):
        self._person_id = person_id
        self._name = name

    def get_details(self) -> str:
        return f"ID: {self._person_id}, Name: {self._name}"

class Staff(Person):
    def __init__(self, person_id: int, name: str, role: str):
        super().__init__(person_id, name)
        self._role = role

    def assign_member(self, member: "Member"):
        return f"Staff {self._name} assigned to Member {member._name}"

class Book:
    def __init__(self, book_id: int, title: str):
        self._book_id = book_id
        self._title = title
        self._is_available = True

    def issue(self):
        if not self._is_available:
            raise ValueError("Book already issued")
        self._is_available = False

    def return_book(self):
        self._is_available = True

class Loan:
    def __init__(self, loan_id: int, issue_date: date, due_date: date):
        self._loan_id = loan_id
        self._issue_date = issue_date
        self._due_date = due_date

    def is_overdue(self, check_date: date) -> bool:
        return check_date > self._due_date

class Member(Person):
    def __init__(self, person_id: int, name: str, contact_no: str):
        super().__init__(person_id, name)
        self._contact_no = contact_no

    def borrow(self, book: Book, loan_id: int, issue_date: date, due_date: date) -> Loan:
        book.issue()
        return Loan(loan_id, issue_date, due_date)
