# Understand the two words that simplify everything about Transit Gateway  
You only need to remember two concepts. 

## 1. Association — Which routing table should I use?  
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

## 2. Propagation — Tell this route table that I exist  
**Propagation = automatically advertise my VPC CIDR to this TGW route table.**    
For example, when you propagate the Database attachment to the Spoke route table, AWS automatically adds:  
```text
10.30.0.0/16 → Database attachment
```
When you propagate the EKS attachment to the Egress route table, AWS automatically adds:  
```text
10.20.0.0/16 → EKS attachment
```
You don't have to manually write:
```hcl
resource "aws_ec2_transit_gateway_route" "..." {
  destination_cidr_block = "10.20.0.0/16"
  # ...
}
```
for every propagated CIDR.  
AWS handles the route entry.  

**Simple analogy**  
Imagine TGW is an office receptionist.  
- **Association:** Which address book should the receptionist consult?  
- **Propagation:** Add my address to this address book automatically.  
- **Static route:** Manually write a special instruction into the address book.
  
Your previous implementation manually wrote every address.  

The new implementation allows AWS to maintain most of the address book.  





