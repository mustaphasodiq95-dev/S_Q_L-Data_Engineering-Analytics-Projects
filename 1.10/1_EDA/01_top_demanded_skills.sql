/*
Question: What are the most in-demand skills for data engineers?
- Join job postings to inner join table similar to query 2
- Identify the top 10 in-demand skills for data engineers
- Focus on remote job postings
- Why? Retrieves the top 10 skills with the highest demand in the remote job market,
    providing insights into the most valuable skills for data engineers seeking remote work
*/
select
   *
   from job_postings_fact jpf
   inner join skills_job_dim as sjd
   ON jpf.job_id = sjd.job_id
   inner join skills_dim as sd
   ON sjd.skill_id = sd.skill_id
   LIMIT 10;

   /*
┌─────────┬────────────┬───┬──────────┬─────────┬─────────────┐
│ job_id  │ company_id │ … │ skill_id │ skills  │    type     │
│  int32  │   int32    │ … │  int32   │ varchar │   varchar   │
├─────────┼────────────┼───┼──────────┼─────────┼─────────────┤
│ 1383293 │    1342767 │ … │        4 │ matlab  │ programming │
│ 1383295 │     273909 │ … │        1 │ python  │ programming │
│ 1383295 │     273909 │ … │        0 │ sql     │ programming │
│ 1383295 │     273909 │ … │       16 │ t-sql   │ programming │
│ 1383295 │     273909 │ … │        9 │ nosql   │ programming │
│ 1383295 │     273909 │ … │       17 │ mongodb │ programming │
│ 1383295 │     273909 │ … │       59 │ mongodb │ databases   │
│ 1383297 │       8236 │ … │        1 │ python  │ programming │
│ 1383297 │       8236 │ … │        2 │ r       │ programming │
│ 1383297 │       8236 │ … │        0 │ sql     │ programming │
└─────────┴────────────┴───┴──────────┴─────────┴─────────────┘
   */
   