import LeanVerify.Transitions
namespace LeanVerify
def dvpx_gateSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= dvpx_gateMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
