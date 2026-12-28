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

---------------------------------------------------------------------------

Selected target = Public attachment.


10. Final TGW route table after files 01–06
This is what you should eventually see in the AWS Transit Gateway route table:
Destination	Attachment	Type
10.10.0.0/16	Public	Propagated
10.20.0.0/16	Private	Propagated
10.30.0.0/16	Database	Propagated
0.0.0.0/0	Public	Static
TGW route	Which file creates it?
10.10.0.0/16	06-tgw-rt-propagations.tf
10.20.0.0/16	06-tgw-rt-propagations.tf
10.30.0.0/16	06-tgw-rt-propagations.tf
0.0.0.0/0	06-tgw-routes.tf
This is the complete routing configuration inside the Transit Gateway

But we still need to tell the individual VPC subnet route tables how to reach the Transit Gateway.

That is the responsibility of file 07.





