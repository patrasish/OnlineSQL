select emp.name as "Employee"
from employee emp join employee mgr on (
                                        (emp.managerid = mgr.id)
                                        and
                                        (emp.salary > mgr.salary)
                                       );