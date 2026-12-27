# Understand the two words that simplify everything about Transit Gateway  
You only need to remember two concepts. 

## 1 Association — Which routing table should I use?  
**Association = which TGW route table is consulted when traffic enters from this VPC?**  

|  Attachment	 |  Associated TGW RT  |   
|------------------------------------|    
| Public	     |   Egress RT         |    
|------------------------------------|  
| EKS	         |   Spoke RT          |    
|------------------------------------|  
| Database	   |   Spoke RT          |  
|------------------------------------|  

Multiple attachments can use the same TGW route table.
