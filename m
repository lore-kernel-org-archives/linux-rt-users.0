Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797024630;
	b=monoKfW4Pk+a7fRD9NMihl7myLTaSEEQ9gLJTa3FRhJSzjcGP0+JiplTP1qe3+XGHunJ
	 b9pfW5sbH62ll3TafxNKzr/NIOJlgaq2UzZim8jLVQ7d5I2TAU2BTrrDKmrCBfUx5EIH2
	 yeqmsHXo1c7Ju90eV2RojvK3AjhFDPnfp1MONyhXMX12RfqAPswVRROHmrVq+DxQQ2Dhr
	 sp5ShmbbRtWZ1XKWPuFE6YcLP9HWJrDMwyOJfkZBZZhQH0YFZBIRNGaNAa2jjbXtIWPFH
	 81+p8A98gZcitExPKibbsmtdaHgKL+Kkf+WxkX1fqbjrJluSIxgAB2Gr9miPmMDrdHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797024630;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Scanned-By;
	bh=oouc9a/1nhXX+effUvyWPFyN0PWfBW3b9P9pOA/3o8s=;
	b=UidwG0j0yhzqKewjssBL5rzmRmRmIucaTJ6FqRum7QMBSR0PbDOP+4yVpDl4J/rzKxYW
	 Gh/mTVZgL8aVF7uG+U7+JydJz8iSXObcLBr024calk3wcjYNTPQvrbJvi+PoMfSyjBv9g
	 fpXSM2H10WiyZUwLpkGl49KppDLPUl1773hqRh7JPkTnwvqQqEQ9FlOuz37yYM6y4lzdh
	 nO2XV1hFgoSMkJgL9dxKC/AC86YOicCCWExCUmJk6JkPYuBUmqeQ6H3osaO5Iyus3b4Tl
	 3Xr1p9yHDIaAPZZP32bUbL3UCHXc8gJWKEXl5ZJtqYBJw5mmflSd3Gh4ET6M+5k88iw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=i8oC+fnd;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 002FB606A31D
	for <linux-rt-users@vger.kernel.org>; Fri, 11 Dec 2026 21:30:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 002FB606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=i8oC+fnd
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797024630;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=oouc9a/1nhXX+effUvyWPFyN0PWfBW3b9P9pOA/3o8s=;
	b=i8oC+fndIwdDQTIdsbSwwwjSxbA0bKNvGTdtqunsY1fzvn9bOp9aFMBLggs+uUwB9xgt/m
	l1a/p57KZKDfetMxXPa+z1Qpc4RG8S31YeRacSP3d76eILpZ4tnv/WlwzDgYvA9eqyUA9P
	GHmwJKpVgTq6GKrUv8FJf2L9VvB8vxs=
Received: from mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS with 8BITMIME (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-489-RwK-cNpDMuixWHkEBYRN5g-1; Fri,
 11 Dec 2026 21:30:26 +0000
X-MC-Unique: RwK-cNpDMuixWHkEBYRN5g-1
X-Mimecast-MFC-AGG-ID: RwK-cNpDMuixWHkEBYRN5g_1797024626
Received: from mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.95])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id E14CB19560B9
	for <linux-rt-users@vger.kernel.org>; Fri, 11 Dec 2026 21:30:25 +0000 (UTC)
Received: from dev-workstation (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id 0606A421;
	Fri, 11 Dec 2026 21:30:24 +0000 (UTC)
From: Chris White <chwhite@redhat.com>
To: jkacur@redhat.com
Cc: linux-rt-users@vger.kernel.org,
	Chris White <chwhite@redhat.com>
Subject: [PATCH v2 0/4] tuna: cpuset isolation error handling and robust teardown
Date: Fri, 11 Dec 2026 13:30:19 -0800
Message-ID: <20261211213023.6516-1-chwhite@redhat.com>
In-Reply-To: <20261113234620.1608227-1-chwhite@redhat.com>
References: <20261113234620.1608227-1-chwhite@redhat.com>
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
X-Scanned-By: MIMEDefang 3.6 on 10.30.177.95

This series hardens tuna's cgroup v2 cpuset isolation and teardown
paths.

- Patch 1: Check cpuset partition state on isolation and propagate errors.
  Ensures that when creating an isolated partition, tuna verifies the
  partition state became 'isolated' (and raises with kernel reason text if
  invalid), rather than silently ignoring errors or invalid partitions.
- Patch 2: Verify cpuset controller is enabled in parent cgroup before
  creating child cpusets, and remove the new directory if activation fails.
- Patch 3: Handle EBUSY and EPERM in thread isolation loops consistently
  with processes, and aggregate unmovable IRQ warnings on stderr into a
  single line. The pre-isolation IRQ masks are also read at the runtime
  CPU count rather than from procfs's online-CPU-width copy, so masks
  referencing offline CPUs are not truncated and mistaken for
  modifications.
- Patch 4: In destroy_cpuset, demote partition to 'member' before rmdir so
  that isolated CPUs are immediately released back to root, and retry rmdir
  on EBUSY with a 1-second bounded backoff to allow terminating or migrating
  tasks to finish draining. The same helper backs Cpuset.destroy(), so the
  auto_destroy context manager drains the same way.

Every commit carries unit tests that run without root, except the
invalid-partition test, which requires root and cgroup v2.

Changes since v1:
- Dropped v1 patch 4 ('tuna: Add --save-state to isolate and a restore
  command'); it is a new feature and will be discussed separately.
- Removed references to internal tooling and machines from the commit
  messages.
- Assisted-by tags now use the AGENT_NAME:MODEL_VERSION format.
- No code changes.

Chris White (4):
  tuna: Check cpuset partition state on isolation and propagate errors
  tuna: Verify cpuset controller is enabled in parent cgroup
  tuna: Handle thread EBUSY/EPERM and aggregate unmovable IRQ warnings
  tuna: Demote partition and retry rmdir on EBUSY in destroy_cpuset

 tests/test_cpuset_errors.py  | 411 +++++++++++++++++++++++++++++++++++
 tests/test_isolate_errors.py | 174 +++++++++++++++
 tuna/cpuset.py               | 124 +++++++++--
 tuna/tuna.py                 |  35 ++-
 4 files changed, 722 insertions(+), 22 deletions(-)
 create mode 100644 tests/test_cpuset_errors.py
 create mode 100644 tests/test_isolate_errors.py

-- 
2.52.0

