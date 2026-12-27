Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798346003;
	b=ARwNNmhlHpPaHxZP9Vq7sIa8cr3S8F95w7oVoNu5/Rapuo9lBMbDO9n69MpHP3l/cQqZ
	 0dv4wltEEh6spQWaLuvcH4y4ua7LTFYFoy3dGhU4y15ecm+M4Qbo8+/p44xZakJLs9oQa
	 DZsUczDN9qCgTdc7TJNyhfoD+3VH/XjYg3F4iS1lCTGRwS5lJqKU7pipU+aM8KMIvtfKS
	 85sLsn6jfmP3+Ldjw6gMhF679tDyRPjXwV6xbHmfFkafC8RPgpiAXoMPfvRFGNJkGYszR
	 rkSqDltrrKBz40fLm5/BmykinTGgtMLBpkZ6fKUYAhI9ThIHlOp7f24+CkWzD2AT79g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798346003;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=yePxMKfr5oTZ3jt1wnl/ARWAUNAduMFioaRssdmz6tU=;
	b=wnsGpNCGxMKJJvfjjfIPb6j2iAn78L037csqpkSQulqzGn3qOgRsRho4B2dHPG2wrgL/
	 IvkoMOHMQbSmuNkGdgVsCMWgXUJbJ09Rmr4ZWmxNiCjVShBZmgC+KBdqGn53CDpNcMXGq
	 +YeKgwWv2SEYU4aj68YQzsBpfXgko+OzQ1LUxgF3DCFU1MEfPKwJTUxF/lnCXL6mIxo6A
	 L7kqUTpExwmznDiR/pDB7jAmq9mDU/yq32RQHBwkRm4Tdtrfpl71280DCZF7/v6jPtBBU
	 2zZPqP5a46/ZnGDSH8ubTr8ntob9NWdV1CLxpYTYwQl0mvqTUwsUo8+UMEetWnwpZfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rLDMQgGQ;
	arc=none smtp.remote-ip=209.85.210.177
Received: from mail-pf1-f177.google.com (mail-pf1-f177.google.com [209.85.210.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0519606A31A
	for <linux-rt-users@vger.kernel.org>; Sun, 27 Dec 2026 04:33:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C0519606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rLDMQgGQ
Received: by mail-pf1-f177.google.com with SMTP id d2e1a72fcca58-8e18ee32ab6so1988468b3a.2
        for <linux-rt-users@vger.kernel.org>; Sat, 26 Dec 2026 20:33:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798346002; x=1798950802; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=yePxMKfr5oTZ3jt1wnl/ARWAUNAduMFioaRssdmz6tU=;
        b=rLDMQgGQ2xZvXdotqBwIHagiat5fvPp9ODhoKOgXPi7gzy40X6DW4bTr3b7pAiHNhg
         0353SPdk+VXAkVBJaZy+Ubz41tXa5zZVb7V2OPKHO7ysxJxGQjgM7bJOPfZ4nWnk0Q3w
         xDKQp16xBHgw4jTPILttyh5MBRkhNk82gWlYnPlDj4HsX32HaUg75AYsUBtPjtm9IZNf
         KDTm6oo5XcRs45z+7kmsriSxbPH+Ap4xUMm9/xvqMA9iqpzxNIcL5CuwdjXa7OvFNW21
         GqitQ6JZMl0bRlGt4x649Fjqve5vJb2Nb9OiNI0Icc70fxr/TFsBNzQK0TydtFGDobky
         VtDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798346002; x=1798950802;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yePxMKfr5oTZ3jt1wnl/ARWAUNAduMFioaRssdmz6tU=;
        b=FGbZfwg6hHe+W35Nqn5clfetf056x6F15XozBis+E33XiwiahfWtv/IcWN+P7kPYjA
         /wd+kogXOyVkQExL7Cj1OiE8hWooQqgOD8R6tNpygUjNYGoVmPmFMHZuQkBJTWIOGqkM
         RhSH5Bltt2Oq6zxmKZqX73MSDflO+8WMQSS9gwmdbekRyenac5av8EcplUF8TdMm5LLA
         42uDnnjyrA1aE1nAiZtq8af14hYlsfvB5S/4SMyUuj9YtFTeiZ60egC0qlQwRHXdBJRD
         95CFnTOckoQycgyC3IVaQ34mRbGBsYJXplutrjzRvW4JMh1q3I6xlWpbOhF5BHDdiWPG
         3vSg==
X-Forwarded-Encrypted: i=1; AL+hErFP6FUUPIpo8TgZo9+/PN9NeQ64STqifHJwxkO0vvqkybRihS5fog3YoOD1piDQxNKd3TnGbIomUQaHxeUjzA==@vger.kernel.org
X-Gm-Message-State: AB4q+uH3P8NBgm1Blk6jMwOG8HdBaYqIUqmWBSeEe5Iv5MWIKw1Ov9mN
	7+9TdKkPyVZc1zZfrSMNcyYYet1BCxANryrErgxDgadKptVlqKKBozts
X-Gm-Gg: AZFdTZeZ1iauti4Z3p1FpRk826w1yWOQek847ak/4ad+b+KoLqQfLyCPCQaE/DUw+HC
	cJb5bkmlHkr4ltaAejyHIsv3lLlNUcg3vc263d6CHN/GcvI7WB0QrVvxTrBcJyNbCQhm1Geu2vH
	jxdG9EFnS7dQo5PEbBZZwT9rPewoaaR8aNIFywwo2l4qZC/gZFFxql9XnA80mpIk2yu155VIwdW
	iX7W4rOnqTUJboSlxQXIpZw2nO+QiFASIhZuzPYxLelRUkWZXLU4VcjY8DcFHyZPiTqpH8MvgFF
	0/5MB+HccygPNAdBewOjht3wDTa8OSTCCUhxNcrqmMiRU40s/g/S73Ex5663VXGWiOjyyOXMVlV
	xFzMlPRSDWP7igus9QbvEj0POo6PHf8fyfiYKcSq8fW0ymMFh2mglcYBdNEb8zPXDOWhikNNabR
	EEQIMeq8uUWqvpTuh4iP5+8Um2Keu6SGYedaj9nMF3dXBWQysW6RJuAoXyans1JDg5y4sxEgXb6
	/rFqAvhX/LzSz2SmhBm2zLN9EOmaWfLq357rfJ2u0WZRV8iD+WiJFS0dPXHtpXEsyO5uz2KdNqx
	MXqf22HY3HJvIP0qSnkWpOjs4qSjj7rTiK7OtChbmovzusZzGCIZJbjy2uMP8oQ=
X-Received: by 2002:a17:90b:4b89:b0:3b9:6402:1e5d with SMTP id 98e67ed59e1d1-3bbbb49da5fmr14259066a91.34.1798346001996;
        Sat, 26 Dec 2026 20:33:21 -0800 (PST)
Received: from [127.0.1.1] ([116.231.106.91])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b98db38120sm24958702a91.3.2026.12.26.20.33.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 20:33:21 -0800 (PST)
From: Chaosheng Qu <chaosheng.qu.linux@gmail.com>
To: Steven Rostedt <rostedt@goodmis.org>, Peter Zijlstra <peterz@infradead.org>, Juri Lelli <juri.lelli@redhat.com>
Cc: Sebastian Andrzej Siewior <bigeasy@linutronix.de>, Martin King <martin3kx@gmail.com>, Thorsten Leemhuis <regressions@leemhuis.info>, David Fisk <lord.xidious@gmail.com>, regressions@lists.linux.dev, linux-kernel@vger.kernel.org, linux-rt-users@vger.kernel.org
Subject: [PATCH v2] sched/rt: push a queued task when its priority is boosted
Date: Sun, 27 Dec 2026 12:28:48 +0800
Message-ID: <1798345728.74227.127490358758355@gmail.com>
In-Reply-To: <CAJiLh+0QvskU67x2y8mpryq1XHg+f68o=ofynyX_0+bb=myA5w@mail.gmail.com>
References: <CAEB5A_91hob8ddOhW=PrO1=O7GrFmSxY3r1-_Ard6x8KHHuJGA@mail.gmail.com> <20260814183652.611e7ecf@gandalf.local.home> <6db9c47f-a1f8-49dd-9e80-f9014d75f9e8@leemhuis.info> <20260903092037.5b739980@gandalf.local.home> <20261015061915.126442-1-chaosheng.qu.linux@gmail.com> <20261015084615.05957ae3@gandalf.local.home> <179526068763.97100.12205093734161349836@gmail.com> <20261124120829.53F8ppqc@linutronix.de> <1795844918.22303.56574936672463@163.com> <CAJiLh+0QvskU67x2y8mpryq1XHg+f68o=ofynyX_0+bb=myA5w@mail.gmail.com>
X-Mailing-List: linux-rt-users@vger.kernel.org
List-Id: <linux-rt-users.vger.kernel.org>
List-Post: <mailto:linux-rt-users@vger.kernel.org>
List-Help: <mailto:linux-rt-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rt-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rt-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rt-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit

A PI boost can make a queued task the highest-priority RT task while it
still cannot run on its own rq. prio_changed_rt() only calls resched_curr()
in that case, so the task waits for the current task to schedule out.

The pull side may not rescue it: pull_rt_task() only picks a task whose
affinity includes the pulling CPU. With RT_PUSH_IPI off, a task whose mask
excludes the idle CPUs can wait behind the hog.

Queue a push when the priority of a queued, non-current RT task goes up.
Refresh its pushable entry first, since it still carries the priority from
enqueue time. push_rt_task() then decides whether a target exists.

Tested-by: David Fisk <lord.xidious@gmail.com>
Signed-off-by: Chaosheng Qu <chaosheng.qu.linux@gmail.com>
---
v2:
- re-add the pushable entry at the new priority before queuing the push; the
  stale priority could make pick_next_pushable_task() return another task and
  kept highest_prio.next from showing the boosted task (Sebastian)
- queue the push only when the boosted task still cannot run locally
- add David's Tested-by for the November 28 version

 kernel/sched/rt.c | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/kernel/sched/rt.c b/kernel/sched/rt.c
index 81a71aa5f094..c61cf34544e9 100644
--- a/kernel/sched/rt.c
+++ b/kernel/sched/rt.c
@@ -2510,8 +2510,18 @@ prio_changed_rt(struct rq *rq, struct task_struct *p, u64 oldprio)
 		 * greater than the current running task
 		 * then reschedule.
 		 */
-		if (p->prio < rq->donor->prio)
+		if (p->prio < rq->donor->prio) {
 			resched_curr(rq);
+		} else if (oldprio > p->prio && p->nr_cpus_allowed > 1) {
+			/*
+			 * The task's priority increased, but it still
+			 * cannot run here. It may be able to run on
+			 * another CPU now, so refresh its pushable
+			 * entry and ask for a push.
+			 */
+			enqueue_pushable_task(rq, p);
+			rt_queue_push_tasks(rq);
+		}
 	}
 }
 
-- 
2.43.0


