import LeanVerify.Transitions
namespace LeanVerify
def greenbharat_aiWithinQuota (st : NodeGuardState) : Prop :=
  st.spent <= greenbharat_aiQuotaCap
end LeanVerify
