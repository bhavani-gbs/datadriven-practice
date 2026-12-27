SELECT
  nspace,
  COUNT(status) AS failing_pods
FROM k8s_pods
WHERE status IN ('Error', 'CrashLoopBackOff')
GROUP BY nspace
HAVING COUNT(status) > 12
