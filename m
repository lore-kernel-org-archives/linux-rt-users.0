Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=52.101.65.65
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796917010;
	b=0ZIiO5nb1ut8XLWiexYsl+ApwlleFzCdsAtOGsF1/9QEtha2IQFRPmjZOSVR9kR0a/8M
	 LU5JG6veVGAu7yViLhJ4e3k8P7lpn6iPq1pgnGBsDOuVQEJXOTSJCFaEw+jtqfFIIYAxH
	 uhh10hIOFWYoZ3zKPdADlVCb5UbsLccv/jFAJUP/ZvuJibJ3qIs2CQZ/39n5hxondQesE
	 xukfMFJkHpZKvZ3u+lgnMbP//TGGkxf9l+zVBBLALJlIgloDaWpZKhmNBTvj9C3Cmil7+
	 C1M/IExZUNQ+PPrFc/BYLRUEhgScR04WibHK9Kim1kzpbtrav33RJa7DrDxuBMc+pYA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917010;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 Content-Type:X-EOPAttributedMessage:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-SMTP-Server:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=3NTlFs4QqJTsDeaJOHuIg7KSvqc/K3BEPgfx+WI16sw=;
	b=qO5+vyRWaN55dBywmACx9+CexMs5JT8srve4XI8NDr6RsuwOXjL/9KiK3jRB6hia6ikZ
	 mpUuf+Kvmrra+ySlkh8YReWp5XDQjx3WKjadjDyQIQCFniPUq1+Vri2ipIl/Zl1u3umyK
	 2QJRp6H5lzOyvQhzLW3JtOfQOmDmeOKRAsvqPdeYJCDKMAVPVSOGw18zOi4mUnbQLGBzS
	 +NhKpEKgolDgUSCPNmHh4A4urlciscnXN2EsiSDrosT851/VjsuKcNN2ASAm0l5tF+AZI
	 LGpEzeeng+mX6vtVgyS1JYcyoBMmX/vzLSVdIHltYP7Y/vrw5mb6dh30UfbyQPr65ew==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ericsson.com;
	spf=pass smtp.mailfrom=ericsson.com;
	dkim=pass header.d=ericsson.com header.i=@ericsson.com header.a=rsa-sha256 header.s=selector2 header.b=i5mB3oPl;
	arc=fail smtp.remote-ip=52.101.65.65
Received: from DU2PR03CU002.outbound.protection.outlook.com (mail-northeuropeazon11011065.outbound.protection.outlook.com [52.101.65.65])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAF45606A325
	for <linux-rt-users@vger.kernel.org>; Thu, 10 Dec 2026 15:36:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AAF45606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ericsson.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ericsson.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ericsson.com header.i=@ericsson.com header.a=rsa-sha256 header.s=selector2 header.b=i5mB3oPl
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=R5TpSW/n3iDBI9MKeDI6DdBmogA0B3QDAgMOZRQFOqw99ctVSpz4lC84lmm1sgddhdkEjDcUO3k+nv6haH/QhsAemAOhWj04P3Cfno+D3ndP9/jyrmycI0lW3oVyYTNzXx3II6X+WlGXmIjvAYf8g1Ylj5IIxz17GXr+vkJ3/0Cp2aj9RSMv1EgNsIQZyvEOsoCojszb5Y2dLSXceZ1SS149pJ75Et8U9gnLuDNM8zZsVPohmknlM1s0qOH8G3VBJFcgSPgwPc+f2+lHcUq92DPAw1DpKTneFynoTKtLCu+Zj52YonL/3XemODwPtnLlUY4ucV8v2c7jYQUiEBGMUw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=3NTlFs4QqJTsDeaJOHuIg7KSvqc/K3BEPgfx+WI16sw=;
 b=pkVvd9Iz3MUGMOTkRvzgyemNltUqod5BMYJQ9j0mFlUTgDL+NgAJAHP11Iy8l78nBzECjFxJNnUUX5i9C10D4n08y2EYHrOf0R3JJP9TaWMD2U4uWWJrqQMwF4OKVJq/9cSO9L/LtAaIh1tVY3DPwcYXH5ktS3Mqj48pz2Xx17qw+Stfwqdj7LAVunvWq2t5B/5wRj6KrKocej03X5mqVtiSNvVDSpIQdvrUbTN4PCyOObHTOSHGIlKDWBCfkiimUhv8/hxKTv5sV1Au4Ogw76VAtRa9VtNngbgWZxjpHbEolnT9qWGdAVClQEpQ/VG/IbCPPv/aWW5HHaj0yUkYwQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 192.176.1.74) smtp.rcpttodomain=redhat.com smtp.mailfrom=ericsson.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=ericsson.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ericsson.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=3NTlFs4QqJTsDeaJOHuIg7KSvqc/K3BEPgfx+WI16sw=;
 b=i5mB3oPle0nYdbyL/2wKcx7NCXfPPLdNa8gRq5Jh0/BqbSxDnERVHkoCbuZHAoqCX27dWOXDy4CThm6DyHBMl9FVPFQ57UJcXfiCyUSOR5/QwqAsZUbT3MdFok7+FOMLjpePY6BihGshPDzJUeI0aNDtnQZmgWHa9dbpLTzFLFmBIruQ2WV5rcsAny0C6eO6zSPFoI+Q/DBkoiPeE52gHnDB2u/HZyYy2pyEmh1BN4kxtOyIrcoCpM4czGefLuOKGX3U8ewN7LhPx0d81Saqzwe4WsjtJeXU5x+lqZ8Dd2shXyGyyg6Ifen62JOOmK4aPYF1wG1wGDPJ4JWMQ2rtOg==
Received: from PR3P191CA0052.EURP191.PROD.OUTLOOK.COM (2603:10a6:102:55::27)
 by GV2PR07MB10335.eurprd07.prod.outlook.com (2603:10a6:150:2ae::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Thu, 10 Dec
 2026 15:36:44 +0000
Received: from MI3PEPF00008480.eurprd02.prod.outlook.com
 (2603:10a6:102:55:cafe::77) by PR3P191CA0052.outlook.office365.com
 (2603:10a6:102:55::27) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Thu,
 10 Dec 2026 15:36:44 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 192.176.1.74) smtp.mailfrom=ericsson.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ericsson.com;
Received-SPF: Pass (protection.outlook.com: domain of ericsson.com designates
 192.176.1.74 as permitted sender) receiver=protection.outlook.com;
 client-ip=192.176.1.74; helo=oa.msg.ericsson.com; pr=C
Received: from oa.msg.ericsson.com (192.176.1.74) by
 MI3PEPF00008480.mail.protection.outlook.com (10.167.240.167) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Thu, 10 Dec 2026 15:36:44 +0000
Received: from seroius18813.sero.gic.ericsson.se (153.88.142.248) by
 smtp-central.internal.ericsson.com (100.87.178.60) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 10 Dec 2026 16:36:43 +0100
Received: from seroiuvd01221.sero.gic.ericsson.se (seroiuvd01221.sero.gic.ericsson.se [10.86.87.142])
	by seroius18813.sero.gic.ericsson.se (Postfix) with ESMTP id 39BF795800;
	Thu, 10 Dec 2026 16:36:43 +0100 (CET)
Received: by seroiuvd01221.sero.gic.ericsson.se (Postfix, from userid 7162142)
	id 0C56E6037A18; Thu, 10 Dec 2026 16:36:43 +0100 (CET)
From: Jinnan Li <jinnan.a.li@ericsson.com>
To: <jinnan.a.li@ericsson.com>
CC: <jkacur@redhat.com>, <linux-rt-users@vger.kernel.org>,
	<tglozar@redhat.com>, <williams@redhat.com>
Subject: [PATCH v3 1/1] cyclictest: add --warm-up option to skip initial cycles from stats
Date: Thu, 10 Dec 2026 16:36:34 +0100
Message-ID: <20261210153634.1556501-2-jinnan.a.li@ericsson.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261210153634.1556501-1-jinnan.a.li@ericsson.com>
References: <20260915130938.3703652-2-jinnan.a.li@ericsson.com>
 <20261210153634.1556501-1-jinnan.a.li@ericsson.com>
X-Mailing-List: linux-rt-users@vger.kernel.org
List-Id: <linux-rt-users.vger.kernel.org>
List-Post: <mailto:linux-rt-users@vger.kernel.org>
List-Help: <mailto:linux-rt-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rt-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rt-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rt-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MI3PEPF00008480:EE_|GV2PR07MB10335:EE_
X-MS-Office365-Filtering-Correlation-Id: 124f1eb2-ac3c-445e-ed24-08df56d36528
X-SMTP-Server: smtp-central.internal.ericsson.com
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|1800799024|376014|82310400026|36860700016|10067099003|56012099006|261022105027099003|261022075727099003|261026140227099003|261102123227099003|261026121527099003|261028144727099003|261021123027099003|261009223027099003|261009221227099003|261021121427099003|22082099003|18002099003|4143699003|5023799004|11063799006|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info:
	BaTZV68z0fw8LuLGYzcLKhLbPvTVOs9NH7nVOnpXrHspqaMfigOSZ4AK2lxbXYfJ7HWq24cD9d0yXzizceqAHlVpK2nNo4xM/IDYLk7bBHH3QRHWoc9UGGMpMwejPxFwUcpn/mIyeLPgtLM8qqXqPI4u9+OOG+DDiaW/bPidapv7uWrU9z9iDzFbNsLbS9YpRMoGdBMmKZvMglO8vzT7w5fqbc1mU3TvGxjECzs/YEB2FcZIkPU9KM0cxVbj9gNRXD0lTHgGQ1RtSmCLhC/6m2mJCvippK7lOOArX26dTXI2qWGHfu3FiCdBWWhLempR7gc0hgmVc6Bj8TKSwY4RUXNOSRMzlAypsQp3ovVWSe3ZGVgVtz8fPtOYwfbQA6EpILnUU1vClTOe7wucTyzdIV21J7CkgF39lUIjB32VVj86i0ZeA4/KpEvlzjdO9puCy6NNQwZDU97kHJw+ovAvrFoK1p312+qJTyPtq/jpvchHRjKrgVXXGhY33DLhsxfLAiN7C7VthK+VmV6OOi95rOce3BV3H4Vm1RNxEJLnT1mq2nA3h/XgsAYPXcQiCslWJgX4oClvxC+Ch0YWZTMKKCH7AJHS38qSzUbJ8r3xsI4k03gCgfToMut7gmWswzW5q/za9kxzuILGQHz0s4JgX/2+9L/V5EFFZD4Fjz2a4dwTYALuQkZHwFKQ/ug4HOflHslGnXfpJsYh2lsplTeezw==
X-Forefront-Antispam-Report:
	CIP:192.176.1.74;CTRY:SE;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:oa.msg.ericsson.com;PTR:office365.se.ericsson.net;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(376014)(82310400026)(36860700016)(10067099003)(56012099006)(261022105027099003)(261022075727099003)(261026140227099003)(261102123227099003)(261026121527099003)(261028144727099003)(261021123027099003)(261009223027099003)(261009221227099003)(261021121427099003)(22082099003)(18002099003)(4143699003)(5023799004)(11063799006)(6133799003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	qxZJZyJLK2yLZrQwzpxpmdN8xriMBqqKDYCuLDcXn8oqeYUnhn0IjKMEP6qXslBgSoVfSDi330cBVaGx93r1ZcGyMTQL4O0QyOrsC0Xz9Ix8gm04L5x9grTxxiOEx1/AOGByg8N3ld6wo4Gc7CirSj0BaZHbAtB5IeHUeMOQphyVUeZ/T4TTkHnKNQfui8vEIppPWKdiFhLAUIxoyEbxzvMag0QwDxZhVqayRASFCgklAIUF2dklGtzZJBvyRmBneE72RpxG9g+U4nWfDkOwKxLFUioj94BrOVO1PfZ3aFY1ufxWYRAW3en2++WhEDSlOud2Aa7fDrDlR+k8CyM2l0BM3Jxq8uIIUigau04NYDQaYYS14IIpE0nDRTDa1fRmMc1E8B/QLdUYwgDHk2PF525m0Hk4m0+Rj+TtT+AnK5xui8aJ1XODNZntpaVZJusP
X-OriginatorOrg: ericsson.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 15:36:44.4298
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 124f1eb2-ac3c-445e-ed24-08df56d36528
X-MS-Exchange-CrossTenant-Id: 92e84ceb-fbfd-47ab-be52-080c6b87953f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=92e84ceb-fbfd-47ab-be52-080c6b87953f;Ip=[192.176.1.74];Helo=[oa.msg.ericsson.com]
X-MS-Exchange-CrossTenant-AuthSource:
	MI3PEPF00008480.eurprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV2PR07MB10335

Add an opt-in --warm-up=N option that runs N warm-up cycles on top of the
requested test. The warm-up cycles are executed but excluded from the
Min/Max/Avg statistics and, when a histogram is requested with -h, from the
histogram as well. This eliminates startup transients (cold cache, TLB
miss, mlockall page faults) from polluting steady-state latency
measurements.

The warm-up period is added on top of the run rather than taken from it:
the requested duration (-D) or loop count (--loops) is measured only after
the warm-up cycles complete. For example, "-D 1s --warm-up 10" runs the 10
warm-up cycles and then measures for one second, and "--loops 2000
--warm-up 300" runs 300 warm-up cycles followed by 2000 measured cycles.
Because warm-up always completes before measurement starts, a short run can
no longer end while still in the warm-up period, so no special-casing or
warning is needed for that. The option name matches RTLA's --warm-up for
consistency.

The option defaults to 0 (disabled), so the default behavior is unchanged:
with --warm-up=0 every cycle is counted and the histogram records every
sample, exactly as before. The feature only takes effect when the user
explicitly asks for it.

A dedicated option is used rather than leaving it to the user to trim
samples afterwards because the transient pollutes the running Min/Max/Avg
that cyclictest itself prints (and the histogram), which cannot be
post-processed away without re-deriving them from the raw samples.

Testing:
  Tested on a target board (kernel 6.6.142 PREEMPT_RT, isolated).

  - Loops on top: "--loops=2000 --warm-up=300" reports C:2000 (the 300
    warm-up cycles run before the 2000 measured ones).
  - Duration on top: "-D 2s -i100000 --warm-up=10" (10 x 100ms = 1s
    warm-up) ran for 3.15s wall clock, versus 2.05s with --warm-up=0,
    confirming warm-up is added on top of the duration.
  - Histogram consistency: with -h and --loops=2000, the histogram sample
    total was 2000 at both --warm-up=0 and --warm-up=300, so the warm-up
    cycles are excluded from the histogram (they are not simply added to
    it).

  Max latency (us), multi-threaded run reproducing the reported case
  (cyclictest -m -p80 -i1000 -d0 -t4 -a4-7 -D2s), first setup thread (T:0),
  three runs per setting:

    Setting          T:0 Max (3 runs)
    --warm-up=0      6 / 5 / 6
    --warm-up=500    2 / 3 / 2

  Without warm-up the first thread to start absorbs the one-time
  cold-cache/TLB/page-fault cost, inflating its Max, while the other
  threads report ~2us. With warm-up the first thread's Max drops back to
  the steady-state level of the other threads. The effective warm-up
  duration is platform-dependent and should be tuned per platform.

Signed-off-by: Jinnan Li <jinnan.a.li@ericsson.com>
---
 src/cyclictest/cyclictest.8 |  22 +++++
 src/cyclictest/cyclictest.c | 163 ++++++++++++++++++++++++++++--------
 2 files changed, 148 insertions(+), 37 deletions(-)

diff --git a/src/cyclictest/cyclictest.8 b/src/cyclictest/cyclictest.8
index fc6121aa..2f025bca 100644
--- a/src/cyclictest/cyclictest.8
+++ b/src/cyclictest/cyclictest.8
@@ -217,6 +217,28 @@ Set the number of loops. The default is 0 (endless). This option is useful
 for automated tests with a given number of test cycles. Cyclictest is
 stopped once the number of timer intervals has been reached.
 .
+.TP
+.B \-\-warm\-up=N
+Run N warm\-up cycles on top of the requested test before measurement
+begins. The warm\-up cycles are executed but excluded from the Min/Max/Avg
+statistics, and from the histogram when
+.B \-h
+is used, which keeps startup transients (cold cache, TLB misses, mlockall
+page faults) out of the reported steady\-state latency. The warm\-up cycles
+are added on top of the run, not taken from it: the requested duration
+.RB ( \-D )
+or loop count
+.RB ( \-\-loops )
+is measured only after warm\-up completes, so
+.B \-\-loops 2000 \-\-warm\-up 300
+runs 300 warm\-up cycles followed by 2000 measured cycles. Latency
+thresholds such as
+.B \-b
+and
+.B \-\-spike
+are not evaluated during warm\-up; they apply again once measurement begins.
+The default is 0, which disables warm\-up (the historical behavior).
+.
 .SS "Output options"
 .
 .TP
diff --git a/src/cyclictest/cyclictest.c b/src/cyclictest/cyclictest.c
index 58b56bce..f27e4828 100644
--- a/src/cyclictest/cyclictest.c
+++ b/src/cyclictest/cyclictest.c
@@ -190,6 +190,20 @@ static int lockall = 0;
 static int histogram = 0;
 static int histofall = 0;
 static int duration = 0;
+static int warmup_loops = 0;	/* warm-up cycles run on top, excluded from stats */
+
+/*
+ * Number of measured cycles for a thread, i.e. the cycles that were actually
+ * folded into Min/Max/Avg and the histogram. Warm-up cycles are run on top of
+ * the requested test and are excluded here.
+ */
+static inline unsigned long measured_cycles(const struct thread_stat *stat)
+{
+	unsigned long w = (unsigned long)warmup_loops;
+
+	return stat->cycles > w ? stat->cycles - w : 0;
+}
+
 static int use_nsecs = 0;
 static int refresh_on_max;
 static int force_sched_other;
@@ -652,6 +666,8 @@ static void *timerthread(void *param)
 	struct itimerspec tspec;
 	struct thread_stat *stat = par->stats;
 	bool need_refresh_max = false;
+	bool in_warmup = false;
+	int stop_armed = 0;
 	int stopped = 0;
 	cpu_set_t mask;
 	pthread_t thread;
@@ -738,9 +754,16 @@ static void *timerthread(void *param)
 	next.tv_nsec += interval.tv_nsec;
 	tsnorm(&next);
 
-	if (duration) {
+	/*
+	 * When no warm-up is requested, arm the duration deadline right away
+	 * so behavior is unchanged. With warm-up, the deadline is (re)armed in
+	 * the loop once the warm-up cycles are done, so the requested duration
+	 * is measured on top of the warm-up period.
+	 */
+	if (duration && warmup_loops == 0) {
 		stop = now;
 		stop.tv_sec += duration;
+		stop_armed = 1;
 	}
 	if (par->mode == MODE_CYCLIC) {
 		if (par->timermode == TIMER_ABSTIME)
@@ -843,29 +866,64 @@ static void *timerthread(void *param)
 			diff = calcdiff_ns(now, next);
 		else
 			diff = calcdiff(now, next);
-		if (diff < stat->min)
-			stat->min = diff;
-		if (diff > stat->max) {
-			stat->max = diff;
-			if (refresh_on_max)
-				need_refresh_max = true;
+		/*
+		 * During the warm-up period we let the timer run but do not
+		 * fold the sample into Min/Max/Avg (or the histogram, or the
+		 * ring buffer below). This keeps one-time startup transients
+		 * (cold cache, TLB, page faults, ...) out of the reported
+		 * steady-state statistics. Rather than collecting everything
+		 * and resetting afterwards, we simply suppress the processing
+		 * while in warm-up, which avoids the fragile reset/boundary
+		 * handling. warmup_loops == 0 disables warm-up entirely and the
+		 * behavior matches the historical one.
+		 */
+		in_warmup = warmup_loops > 0 &&
+			    stat->cycles < (unsigned long)warmup_loops;
+
+		if (!in_warmup) {
+			if (diff < stat->min)
+				stat->min = diff;
+			if (diff > stat->max) {
+				stat->max = diff;
+				if (refresh_on_max)
+					need_refresh_max = true;
+			}
+			if (need_refresh_max) {
+				if (!pthread_mutex_trylock(&refresh_on_max_lock)) {
+					pthread_cond_signal(&refresh_on_max_cond);
+					pthread_mutex_unlock(&refresh_on_max_lock);
+					need_refresh_max = false;
+				}
+			}
+			stat->avg += (double) diff;
 		}
-		if (need_refresh_max) {
-			if (!pthread_mutex_trylock(&refresh_on_max_lock)) {
-				pthread_cond_signal(&refresh_on_max_cond);
-				pthread_mutex_unlock(&refresh_on_max_lock);
-				need_refresh_max = false;
+
+		/*
+		 * The warm-up period is added on top of the requested run: the
+		 * duration deadline only starts counting once warm-up is done,
+		 * so e.g. "-D 1s --warm-up 10" runs for the 10 warm-up cycles
+		 * plus one second of measured time.
+		 */
+		if (duration && !stop_armed && !in_warmup) {
+			ret = clock_gettime(par->clock, &stop);
+			if (ret != 0) {
+				if (errno != EINTR)
+					warn("clock_gettime() failed: %s\n",
+					     strerror(errno));
+				goto out;
 			}
+			stop.tv_sec += duration;
+			stop_armed = 1;
 		}
-		stat->avg += (double) diff;
 
-		if (trigger && (diff > trigger))
+		if (!in_warmup && trigger && (diff > trigger))
 			trigger_update(par, diff, calctime(now));
 
-		if (duration && (calcdiff(now, stop) >= 0))
+		if (duration && stop_armed && (calcdiff(now, stop) >= 0))
 			shutdown++;
 
-		if (!stopped && tracelimit && (diff > tracelimit)) {
+		if (!in_warmup && !stopped && tracelimit &&
+		    (diff > tracelimit)) {
 			stopped++;
 			shutdown++;
 			pthread_mutex_lock(&break_thread_id_lock);
@@ -880,14 +938,20 @@ static void *timerthread(void *param)
 		}
 		stat->act = diff;
 
-		if (par->bufmsk) {
-			stat->values[stat->cycles & par->bufmsk] = diff;
+		if (!in_warmup && par->bufmsk) {
+			unsigned long idx = measured_cycles(stat);
+
+			stat->values[idx & par->bufmsk] = diff;
 			if (smi)
-				stat->smis[stat->cycles & par->bufmsk] = diff_smi;
+				stat->smis[idx & par->bufmsk] = diff_smi;
 		}
 
-		/* Update the histogram */
-		if (histogram)
+		/*
+		 * Update the histogram, skipping samples taken during the
+		 * warm-up period so the histogram stays consistent with the
+		 * suppressed Min/Max/Avg statistics.
+		 */
+		if (histogram && !in_warmup)
 			hist_sample(stat->hist, diff);
 
 		stat->cycles++;
@@ -907,7 +971,13 @@ static void *timerthread(void *param)
 			tsnorm(&next);
 		}
 
-		if (par->max_cycles && par->max_cycles == stat->cycles)
+		/*
+		 * The warm-up cycles are added on top of the requested loop
+		 * count, so a run of "--loops N --warm-up W" performs W warm-up
+		 * cycles followed by N measured cycles.
+		 */
+		if (par->max_cycles &&
+		    par->max_cycles + (unsigned long)warmup_loops == stat->cycles)
 			break;
 	}
 
@@ -992,6 +1062,10 @@ static void display_help(int error)
 	       "                           This value is written to /dev/cpu_dma_latency\n"
 	       "                           and affects c-states. The default is 0\n"
 	       "-l LOOPS --loops=LOOPS     number of loops: default=0(endless)\n"
+	       "         --warm-up=N       run N warm-up cycles on top of the test,\n"
+	       "                           excluded from min/max/avg and the histogram\n"
+	       "                           to exclude startup transients (cold cache,\n"
+	       "                           TLB miss, page faults): default=0(off)\n"
 	       "         --mainaffinity=CPUSET\n"
 	       "			   Run the main thread on CPU #N. This only affects\n"
 	       "                           the main thread and not the measurement threads\n"
@@ -1120,7 +1194,7 @@ enum option_values {
 	OPT_AFFINITY=1, OPT_BREAKTRACE, OPT_CLOCK,
 	OPT_DEFAULT_SYSTEM, OPT_DISTANCE, OPT_DURATION, OPT_LATENCY,
 	OPT_FIFO, OPT_HISTOGRAM, OPT_HISTOFALL, OPT_HISTFILE,
-	OPT_INTERVAL, OPT_JSON, OPT_MAINAFFINITY, OPT_LOOPS, OPT_MLOCKALL,
+	OPT_INTERVAL, OPT_JSON, OPT_MAINAFFINITY, OPT_LOOPS, OPT_WARMUP, OPT_MLOCKALL,
 	OPT_REFRESH, OPT_NANOSLEEP, OPT_NSECS, OPT_OSCOPE, OPT_PRIORITY,
 	OPT_QUIET, OPT_PRIOSPREAD, OPT_RELATIVE, OPT_RESOLUTION,
 	OPT_SYSTEM, OPT_SMP, OPT_THREADS, OPT_TRIGGER,
@@ -1159,6 +1233,7 @@ static void process_options(int argc, char *argv[], int max_cpus)
 			{"json",             required_argument, NULL, OPT_JSON },
 			{"laptop",	     no_argument,	NULL, OPT_LAPTOP },
 			{"loops",            required_argument, NULL, OPT_LOOPS },
+			{"warm-up",          required_argument, NULL, OPT_WARMUP },
 			{"mainaffinity",     required_argument, NULL, OPT_MAINAFFINITY},
 			{"mlockall",         no_argument,       NULL, OPT_MLOCKALL },
 			{"refresh_on_max",   no_argument,       NULL, OPT_REFRESH },
@@ -1270,6 +1345,8 @@ static void process_options(int argc, char *argv[], int max_cpus)
 		case 'l':
 		case OPT_LOOPS:
 			max_cycles = atoi(optarg); break;
+		case OPT_WARMUP:
+			warmup_loops = atoi(optarg); break;
 		case OPT_MAINAFFINITY:
 			if (optarg) {
 				parse_cpumask(optarg, max_cpus, &main_affinity_mask);
@@ -1461,6 +1538,11 @@ static void process_options(int argc, char *argv[], int max_cpus)
 	if (num_threads < 1)
 		error = 1;
 
+	if (warmup_loops < 0) {
+		warn("--warm-up must be >= 0, ignoring warm-up\n");
+		warmup_loops = 0;
+	}
+
 	if (aligned && secaligned)
 		error = 1;
 
@@ -1565,9 +1647,12 @@ static void print_hist(struct thread_param *par[], int nthreads)
 		fprintf(fd, " %05lu", par[j]->stats->min);
 	fprintf(fd, "\n");
 	fprintf(fd, "# Avg Latencies:");
-	for (j = 0; j < nthreads; j++)
-		fprintf(fd, " %05lu", par[j]->stats->cycles ?
-		       (long)(par[j]->stats->avg/par[j]->stats->cycles) : 0);
+	for (j = 0; j < nthreads; j++) {
+		unsigned long c = measured_cycles(par[j]->stats);
+
+		fprintf(fd, " %05lu", c ?
+		       (long)(par[j]->stats->avg / c) : 0);
+	}
 	fprintf(fd, "\n");
 	fprintf(fd, "# Max Latencies:");
 	maxmax = 0;
@@ -1611,6 +1696,7 @@ static void print_hist(struct thread_param *par[], int nthreads)
 static void print_stat(FILE *fp, struct thread_param *par, int index, int verbose, int quiet)
 {
 	struct thread_stat *stat = par->stats;
+	unsigned long avg_cycles = measured_cycles(stat);
 
 	if (!verbose) {
 		if (quiet != 1) {
@@ -1623,9 +1709,9 @@ static void print_stat(FILE *fp, struct thread_param *par, int index, int verbos
 				        "Min:%7ld Act:%5ld Avg:%5ld Max:%8ld";
 
 			fprintf(fp, fmt, index, stat->tid, par->prio,
-				par->interval, stat->cycles, stat->min,
-				stat->act, stat->cycles ?
-				(long)(stat->avg/stat->cycles) : 0, stat->max);
+				par->interval, avg_cycles, stat->min,
+				stat->act, avg_cycles ?
+				(long)(stat->avg / avg_cycles) : 0, stat->max);
 
 			if (smi)
 				fprintf(fp, " SMI:%8ld", stat->smi_count);
@@ -1633,7 +1719,7 @@ static void print_stat(FILE *fp, struct thread_param *par, int index, int verbos
 			fprintf(fp, "\n");
 		}
 	} else {
-		while (stat->cycles != stat->cyclesread) {
+		while (measured_cycles(stat) != stat->cyclesread) {
 			unsigned long diff_smi;
 			long diff = stat->values
 			    [stat->cyclesread & par->bufmsk];
@@ -1667,6 +1753,7 @@ static void rstat_print_stat(struct thread_param *par, int index, int verbose, i
 {
 	struct thread_stat *stat = par->stats;
 	int fd = rstat_fd;
+	unsigned long avg_cycles = measured_cycles(stat);
 
 	if (!verbose) {
 		if (quiet != 1) {
@@ -1679,9 +1766,9 @@ static void rstat_print_stat(struct thread_param *par, int index, int verbose, i
 				        "Min:%7ld Act:%5ld Avg:%5ld Max:%8ld";
 
 			dprintf(fd, fmt, index, stat->tid, par->prio,
-				par->interval, stat->cycles, stat->min,
-				stat->act, stat->cycles ?
-				(long)(stat->avg/stat->cycles) : 0, stat->max);
+				par->interval, avg_cycles, stat->min,
+				stat->act, avg_cycles ?
+				(long)(stat->avg / avg_cycles) : 0, stat->max);
 
 			if (smi)
 				dprintf(fd, " SMI:%8ld", stat->smi_count);
@@ -1689,7 +1776,7 @@ static void rstat_print_stat(struct thread_param *par, int index, int verbose, i
 			dprintf(fd, "\n");
 		}
 	} else {
-		while (stat->cycles != stat->cyclesread) {
+		while (measured_cycles(stat) != stat->cyclesread) {
 			unsigned long diff_smi;
 			long diff = stat->values
 			    [stat->cyclesread & par->bufmsk];
@@ -1922,10 +2009,11 @@ static void write_stats(FILE *f, void *data)
 			hist_print_json(s->hist, f);
 			fprintf(f, "      },\n");
 		}
-		fprintf(f, "      \"cycles\": %ld,\n", s->cycles);
+		fprintf(f, "      \"cycles\": %ld,\n", measured_cycles(s));
 		fprintf(f, "      \"min\": %ld,\n", s->min);
 		fprintf(f, "      \"max\": %ld,\n", s->max);
-		fprintf(f, "      \"avg\": %.2f,\n", s->avg/s->cycles);
+		fprintf(f, "      \"avg\": %.2f,\n", measured_cycles(s) ?
+			s->avg / measured_cycles(s) : 0.0);
 		fprintf(f, "      \"cpu\": %d,\n", par[i]->cpu);
 		fprintf(f, "      \"node\": %d\n", par[i]->node);
 		fprintf(f, "    }%s\n", i == num_threads - 1 ? "" : ",");
@@ -2298,7 +2386,8 @@ int main(int argc, char **argv)
 		for (i = 0; i < num_threads; i++) {
 
 			print_stat(stdout, parameters[i], i, verbose, quiet);
-			if (max_cycles && statistics[i]->cycles >= max_cycles)
+			if (max_cycles && statistics[i]->cycles >=
+			    max_cycles + (unsigned long)warmup_loops)
 				allstopped++;
 		}
 
-- 
2.50.1

