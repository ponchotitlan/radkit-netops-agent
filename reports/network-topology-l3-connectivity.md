# Network Topology - L3 Connectivity

**Generated:** 2024
**Devices:** IOS-XR (xrd), IOS-XE (c8000v, iosv-l2)

## Topology Diagram

```mermaid
graph TB
    subgraph Management["Management Network - 10.10.20.0/24"]
        MGT_NET["🌐 10.10.20.0/24"]
    end
    
    subgraph XR["IOS-XR Device"]
        XRD["xrd<br/>IOS-XR"]
    end
    
    subgraph XE1["IOS-XE Device"]
        C8K["c8000v<br/>IOS-XE"]
    end
    
    subgraph XE2["IOS-XE Device"]
        IOSV["iosv-l2<br/>IOS-XE"]
    end
    
    XRD -->|"MgmtEth0/RP0/CPU0/0<br/>10.10.20.27<br/>Status: Up"| MGT_NET
    C8K -->|"GigabitEthernet1<br/>10.10.20.21<br/>Status: Up"| MGT_NET
    IOSV -->|"GigabitEthernet0/0<br/>10.10.20.22<br/>Status: Up"| MGT_NET
    
    C8K -.->|"Gi2<br/>172.16.30.254<br/>Status: Admin Down"| ISOLATED1["❌ Isolated<br/>172.16.30.0/24"]
    IOSV -.->|"VLAN200<br/>192.168.200.1<br/>Status: Down"| ISOLATED2["❌ Isolated<br/>192.168.200.0/24"]
    
    style XRD fill:#ff9999,stroke:#cc0000,stroke-width:2px
    style C8K fill:#99ccff,stroke:#0066cc,stroke-width:2px
    style IOSV fill:#99ccff,stroke:#0066cc,stroke-width:2px
    style MGT_NET fill:#90EE90,stroke:#228B22,stroke-width:3px
    style ISOLATED1 fill:#ddd,stroke:#999,stroke-dasharray: 5 5
    style ISOLATED2 fill:#ddd,stroke:#999,stroke-dasharray: 5 5
```

## Device Details

### 1. xrd (IOS-XR)
- **MgmtEth0/RP0/CPU0/0**: `10.10.20.27/24` ✅ Up
- **GigabitEthernet0/0/0/0**: Unassigned, Admin Down

### 2. c8000v (IOS-XE)
- **GigabitEthernet1**: `10.10.20.21/24` ✅ Up
- **GigabitEthernet2**: `172.16.30.254/24` ⚠️ Admin Down (isolated)
- **GigabitEthernet3**: Unassigned, Admin Down
- **GigabitEthernet4**: Unassigned, Admin Down

### 3. iosv-l2 (IOS-XE)
- **GigabitEthernet0/0**: `10.10.20.22/24` ✅ Up
- **GigabitEthernet0/1-0/3**: Unassigned, Up
- **GigabitEthernet1/0**: Unassigned, Up
- **VLAN200**: `192.168.200.1/24` ⚠️ Down (isolated)

## Summary

**Active L3 Connectivity:**
- All three devices are connected via the **10.10.20.0/24** management network
- **xrd** (IOS-XR) ↔ **c8000v** (IOS-XE) ↔ **iosv-l2** (IOS-XE) can reach each other through this network

**Inactive/Isolated Networks:**
- `172.16.30.0/24` on c8000v (Gi2 is admin down)
- `192.168.200.0/24` on iosv-l2 (VLAN200 is down)

---
*Generated using RADKit Network Operations Agent*
