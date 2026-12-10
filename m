Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.162.64
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796917024;
	b=JITKoF8oO+buIZu7B2AyINY0g84MMk6F0kYeSgrx9avQ2fW4mnNAD1iAA5H1bU1qDtOF
	 Z9HY141MKOWLg7pjRjt6k1tpHQ1uhSMYI+oR+Pz+R9UK3gKfvg0umei01LES0tccYiLYj
	 0yP/mIEknrNwtwwZ3xydkymbv3sb3MdBcopDBbS+oghgSNyQOOqFhve9+ZHbWH+FcCqnJ
	 kx9prTpoxwYsD3WynIk6BUqfYbxix/td0rGDkGDhr5buVTzLXf0T8CejWrLbOk6E/0EfN
	 EC7V6BIH7HZENNOPtLvKTJg3uGavdR/1PnI/r/DRzAt6n+iHYGt7fzNyCeYasAhvvUw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917024;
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
	bh=E09DbDrnQWJdn+pEAmMvCn7lJB97dTmnp0mxcnQPiwk=;
	b=NSyuA6FYpH8juAnErNxuRVwmiAwWdHvkgyUy3jEvgjC08WFeN8qNEUJiOyltyZZM1YQV
	 7yHFxzzd04gd2tU6ue9ZHP3XzMdC3zwGmgfUrQ0NuLRjdnLyxsoTv0sjhjriudEhRbqaT
	 xOJyWvX1q5cMPwQNkDKKcJJiLK92qOiLhKQEKwh0UpxgasvkeqalpePK5big76fTDsy81
	 P7XlzbpnH7NtxWj65/n/mc5cOt0eBLC/u68rifD9LRPdVh3M1G9dXMh6sl9FCLtwWzZOk
	 MftdmVmG4TW7drJ8X/4/gCTgANDBn5KlHstGwI8+6k63HTuKMJPjGoii1F+/ZakR+oQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ericsson.com;
	spf=pass smtp.mailfrom=ericsson.com;
	dkim=pass header.d=ericsson.com header.i=@ericsson.com header.a=rsa-sha256 header.s=selector2 header.b=NxvdO8BM;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.162.64
Received: from PA4PR04CU001.outbound.protection.outlook.com (mail-francecentralazon11013064.outbound.protection.outlook.com [40.107.162.64])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C75C7606A31A
	for <linux-rt-users@vger.kernel.org>; Thu, 10 Dec 2026 15:37:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C75C7606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ericsson.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ericsson.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ericsson.com header.i=@ericsson.com header.a=rsa-sha256 header.s=selector2 header.b=NxvdO8BM
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=qLr8iNzvf1lwTivYp3rtMx4Eu1DvCmH4MNsqOPy/0MZaBL6tCqeBLPAbmWMX1Y+KoJqvIMukQ+RScFlJ/JokUOgcnUj3eWVjWeVxCOFM8wCm4CtQE0pA9kE+/OwiGhXsKjWuaQDKr73yYCEst63U8To2wk7/6XSl8GvXeK/xheMt46SCciq1S60wt4xz6T35Lf7rlwwa1fHIPbHhVDI9GmcBi0fHgy/+whih7voNXpofd+OKCLMoJxZFiHYIczYNIdtWwY28g9zdtiqnx+73gYFzSHSXiFPR0GUwtsz70OhWU+ErwTC/BO2PGda7SKyJ2TGUu6bhyLTQDzIQs5BijQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=E09DbDrnQWJdn+pEAmMvCn7lJB97dTmnp0mxcnQPiwk=;
 b=AT0gIG8pBHmwa69BXDOkOqJzEhhSrC1oOuBiyCsIAG65D6cKBAFsl3Gr0pB0I7Tn/5r2pen5qfUBSYa/iLEjA5XNrVOhUx3cN/thJGJu6tBMJYu0rqc02OLy1JyPflxVDYL22QqjJfdeLHwm+6ihPv9Guf1/rOcAXeSNcbAwciI3cI//URHx3jn2UVR/oFYzMa9VxY42Hisz+FEWsFxUCoDG9rZyCaTJrD/lo/CQ6f/JZxIFhomj7uYyda37vcVH4aNiSEqPnmgAGnLqxYAQhYof/Ef2zi2FGBFnCEidTIGVysBJNDneWHNOmFZH2UOJb6bGriiDX4bkNEyn5rV6Zg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 192.176.1.74) smtp.rcpttodomain=redhat.com smtp.mailfrom=ericsson.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=ericsson.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ericsson.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=E09DbDrnQWJdn+pEAmMvCn7lJB97dTmnp0mxcnQPiwk=;
 b=NxvdO8BMrWW2v1E5evj3e6n7kkIDEAJ4saP6KOpw6TZ+DqWRtmd2W42DZ6ieFFZRz20Bjse4qGc8xWPAEvXS8Rc192fx25EFU6fqcLvmpLfYS2HgsgiWy5CnwZYKwUFnffGdydZ7SXngxzZ/0DWnlFN5hdMK5EdaKhm96rUmnP+rvZT9XLUFKJrgfrVqunppJb8h0Gby1k6LTycHhmj5Dg1G0QYlptAVK9dpkf6C2TPqBN2jEX1er7KFDlI18iRqee3oA6CNZNw7l1YgCFET/L7XhTouoxiaxDHLDMweVq/3FfF3cmNRVifQRWXBDw/1nTg+Js17FpRgLiQGGzExqw==
Received: from AS9PR05CA0170.eurprd05.prod.outlook.com (2603:10a6:20b:496::31)
 by DBAPR07MB6920.eurprd07.prod.outlook.com (2603:10a6:10:19c::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Thu, 10 Dec
 2026 15:37:00 +0000
Received: from AMS1EPF00000092.eurprd05.prod.outlook.com
 (2603:10a6:20b:496:cafe::7d) by AS9PR05CA0170.outlook.office365.com
 (2603:10a6:20b:496::31) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Thu,
 10 Dec 2026 15:37:00 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 192.176.1.74) smtp.mailfrom=ericsson.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ericsson.com;
Received-SPF: Pass (protection.outlook.com: domain of ericsson.com designates
 192.176.1.74 as permitted sender) receiver=protection.outlook.com;
 client-ip=192.176.1.74; helo=oa.msg.ericsson.com; pr=C
Received: from oa.msg.ericsson.com (192.176.1.74) by
 AMS1EPF00000092.mail.protection.outlook.com (10.167.242.89) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Thu, 10 Dec 2026 15:37:00 +0000
Received: from seroius18814.sero.gic.ericsson.se (153.88.142.248) by
 smtp-central.internal.ericsson.com (100.87.178.62) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 10 Dec 2026 16:36:37 +0100
Received: from seroiuvd01221.sero.gic.ericsson.se (seroiuvd01221.sero.gic.ericsson.se [10.86.87.142])
	by seroius18814.sero.gic.ericsson.se (Postfix) with ESMTP id A0C354020B41;
	Thu, 10 Dec 2026 16:36:36 +0100 (CET)
Received: by seroiuvd01221.sero.gic.ericsson.se (Postfix, from userid 7162142)
	id 707C36037BAD; Thu, 10 Dec 2026 16:36:36 +0100 (CET)
From: Jinnan Li <jinnan.a.li@ericsson.com>
To: <jinnan.a.li@ericsson.com>
CC: <jkacur@redhat.com>, <linux-rt-users@vger.kernel.org>,
	<tglozar@redhat.com>, <williams@redhat.com>
Subject: [PATCH v3 0/1] cyclictest: add --warm-up option to skip initial cycles
Date: Thu, 10 Dec 2026 16:36:33 +0100
Message-ID: <20261210153634.1556501-1-jinnan.a.li@ericsson.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20260915130938.3703652-2-jinnan.a.li@ericsson.com>
References: <20260915130938.3703652-2-jinnan.a.li@ericsson.com>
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
X-MS-TrafficTypeDiagnostic: AMS1EPF00000092:EE_|DBAPR07MB6920:EE_
X-MS-Office365-Filtering-Correlation-Id: e0dfaf67-77c6-4a3d-4316-08df56d36e85
X-SMTP-Server: smtp-central.internal.ericsson.com
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|82310400026|36860700016|1800799024|23010399003|6133799003|18002099003|11063799006|22082099003|3023799007|261009221227099003|56012099006|261022105027099003|261026140227099003|10067099003|261022075727099003|261102123227099003|261021123027099003|261021121427099003|261009223027099003|261026121527099003|261028144727099003;
X-Microsoft-Antispam-Message-Info:
	s9KVa12WHubtEJKXG8PUBvDtSdIMHAmWqr959t01hDgWRCHQznh7pqKuwfy3+fu1sd5TIruM13KrmidKsxylFiHGR1S8Lrfaqg6AFHLPe/SqlXHqqjFLsbup26ITzU5w4oQsnl/ANTyl8UlXqjwKVDLBLHJDKX4j/m2hW4dTDXdZXRP7g+BeZBWA77bUgv4ZSqLl9lq8sdOiEBr6ntT1cdXiiu4cymQwOFZ19iy53r2zrATRULAWKuB8VePKhg5bIg5nRGjch5Dtuoic94+yfWpfzSY9F0Whz7jpYcPecbhU3J81Jl53G1Ccshut0kYTc2zdddevj+QsRhfqqk6ZdlQBTh0fllG+8sZg4dkXckmnbelsnxJVon8rcyuNIdKKlzEIP7igZ24ZYnvU0Z+ahDauCH1ZHAkl6ZHWvvRzl4tbpf1x7rzo9UQLB1G6NY4sURIkoatnOsE36z1oVf/CWzKXWheuuFDXHLzWnvHMP+qJkWW4ONPQm7TRMhqQfZBCyzEQby8bHmB7lfP5EwM6jC6A+z67iZkMjc2+vCWZvT4cCnKS+ky0l9vP6BGggKLD58sq0Sm0vrqWNa5yKMr0i4H0t/Y52eEbVXBE3V0OmCBa9jj5cyEQOUmmN48N8D/hkL2zZ0yR4pNx/h3PG4JI3FaiDjPKBSwnzB4tuG21TvXfR3swHswYEAL1dQZA3A1qcS938NMzv5Fg/p50D4nGbA==
X-Forefront-Antispam-Report:
	CIP:192.176.1.74;CTRY:SE;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:oa.msg.ericsson.com;PTR:office365.se.ericsson.net;CAT:NONE;SFS:(13230040)(376014)(82310400026)(36860700016)(1800799024)(23010399003)(6133799003)(18002099003)(11063799006)(22082099003)(3023799007)(261009221227099003)(56012099006)(261022105027099003)(261026140227099003)(10067099003)(261022075727099003)(261102123227099003)(261021123027099003)(261021121427099003)(261009223027099003)(261026121527099003)(261028144727099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	53XbH/rlMU4eABsLY6mKJeLxBUs34RvSQTARA4tVejrF6I6Z3tTqwmrPvh2Sm7ErIeqWabyxYi8oUeBVo4OTSC2qZdAcYa1w1PCdeC4Jv+qhAASB5OzARq6l1Ww+wz58r4czK0el2MEiZw+mlbCO1E2iaxnUrX3R5S3L9cpaKfEHP50LoRerrFfqdw21uXO0Ti0DsP2LpW+TAJGnmJUVe7lnK8EvqaBC8D0uuxQH94YtmFmswcDHGbiqmV5fOOXSduJGDyl73T2+xZhfRdvju1xeY/DTuKkfCU0JlXzyZO3cRfIfg6Ikkt4oP3tJWyGg6/miuF5KKdqH7ulyhrchppRyp6OIa9g/KnVwsgrQVDjuAQoqwyZ9rL78mSJ29dFdAlCiVohZlnGp7LCBnw+EG+8FSpgiLFSJfn4dReHGS9d22WpNtMJmQzufrVjc3oq8
X-OriginatorOrg: ericsson.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 15:37:00.1555
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: e0dfaf67-77c6-4a3d-4316-08df56d36e85
X-MS-Exchange-CrossTenant-Id: 92e84ceb-fbfd-47ab-be52-080c6b87953f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=92e84ceb-fbfd-47ab-be52-080c6b87953f;Ip=[192.176.1.74];Helo=[oa.msg.ericsson.com]
X-MS-Exchange-CrossTenant-AuthSource:
	AMS1EPF00000092.eurprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DBAPR07MB6920

Hi John, Clark, Tomas,

Thanks John for the review of v2. v3 addresses your comments:

  - Verbose output (-v): the ring buffer was only written outside the
    warm-up period but still indexed by the total cycle count, so the
    first N slots read back as 0 and were reported as cycles. The
    buffer is now indexed by the number of measured cycles and the -v
    readers (print_stat() and rstat_print_stat()) stop at the number of
    measured cycles. The warm-up cycles are excluded from the -v output,
    consistent with min/max/avg, the histogram and the JSON output. For
    example "-v --warm-up 5 --loops 8" now prints 8 lines, numbered
    0..7, none of them zero.

  - clock_gettime() returns -1 and sets errno, so the EINTR check in the
    code added by this patch now tests errno instead of ret. The
    warning also prints strerror(errno) instead of the raw number.

  - Rebased on current main (v2.11). The duplicate #include
    <stdbool.h> is gone, since it is already in the tree.

  - Not from your review, found while testing: -b (--breaktrace) and
    --spike were still evaluated while in warm-up, so a startup
    transient could end the run before any measured cycle ("-b 1
    --warm-up=300" stopped during warm-up with C:0), or be recorded as
    a spike. Both are now skipped during warm-up and apply again once
    measurement begins. The man page says so. This is separate from the
    points above, so please say if you would rather have it as a
    follow-up patch.

Changes since v2:
  - Fix -v output for warm-up cycles (see above).
  - Test errno, not the return value, for EINTR after clock_gettime(),
    and print strerror(errno) in the warning.
  - Do not evaluate -b and --spike during warm-up.
  - Drop the duplicate stdbool.h include, rebase on v2.11.

Changes in v2 (since the RFC):
  - Renamed --warmup to --warm-up, no short option.
  - Suppress sample processing during warm-up instead of resetting the
    statistics afterwards.
  - Warm-up cycles run on top of -D / --loops.

Jinnan Li (1):
  cyclictest: add --warm-up option to skip initial cycles from stats

 src/cyclictest/cyclictest.8 |  22 +++++
 src/cyclictest/cyclictest.c | 163 ++++++++++++++++++++++++++++--------
 2 files changed, 148 insertions(+), 37 deletions(-)

-- 
2.50.1

