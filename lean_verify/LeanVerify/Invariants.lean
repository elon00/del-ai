import LeanVerify.Transitions
namespace LeanVerify
def del_aiWithinQuota (st : NodeGuardState) : Prop :=
  st.spent <= del_aiQuotaCap
end LeanVerify
