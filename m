Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=49.12.199.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797185213;
	b=mMuWtzlXgpmIY0YuXVQxTI2zv8cD9QUSEB7xCJPROaxAS9LOSH6ueDNNwJcoP1MyZDv0
	 lIDamEK1fmlj+6rz/jHAhIzabZitLuPZxt+BSrvzV2O0qprR8Z30b4IihNDI3Esp9GApl
	 FY23SIL25CqiuY4p5edcVvd1KsIOYXOBUZcNLmzC7s3KbQqPMUYbSt1c7fHITBVljkqjN
	 ehJ7MgQ9Sr+FLBLcbG8OCoaDvIoNvkhbpvTWHdIHlpKPzvGN7sL1C1GsqBirU4mEsLazo
	 wqEoNkfeUN6rnHRY+1ydshgZL2KgPbiRVjyCMRDkl+Po3YmLaGOOqb8osHWXvz+vHHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797185213;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:Date:From:To:Subject:
	 Message-ID:MIME-Version:Content-Type:Content-Disposition;
	bh=EBz3NFV58wzZPpuTlnuVMt4TeB3hhup9CIwd2C8t7DI=;
	b=oCG/OrJIPsbsCIsL1So5+8LqImc9TQXd8edOh8pb3i2vvjwioEBzZLFp/dPQQ7CiZESb
	 c/dfSa3qMWHBg4W002AZxi6n4kGY79Vng5rq6U18FDkWhpz2VM5B2rO23oyaMEroIYY4y
	 v9g/wjh9Z+xb1sS6a9ommbMJzUM20LFwbXlA1Po6T1sTQGPDZlbb10G4G3g/nCYBq9Nb6
	 sd2yLZfK24nqeX59YLcSMwznkeS/d5TGFGWKi/dXZNMhFQdhdV2Y+1gkZpOtbIUy1r/O4
	 /HSiMIrHv3jnlSLBvunIt0mM28irXVhWaQjgNhKsuLo+jZzlJmOi9BpaSxqqTKkorWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=monom.org;
	spf=pass smtp.mailfrom=monom.org;
	dkim=pass header.d=monom.org header.i=@monom.org header.a=ed25519-sha256 header.s=v1-ed25519-20260726 header.b=DrUtACnC;
	dkim=pass header.d=monom.org header.i=@monom.org header.a=rsa-sha256 header.s=v1-rsa-20260726 header.b=By2EJDDo;
	arc=none smtp.remote-ip=49.12.199.46
Received: from mail.nearlyone.de (mail.nearlyone.de [49.12.199.46])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E666606A31D;
	Sun, 13 Dec 2026 18:06:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6E666606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=monom.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=monom.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass header.d=monom.org header.i=@monom.org header.a=ed25519-sha256 header.s=v1-ed25519-20260726 header.b=DrUtACnC;
	dkim=pass (2048-bit key, unprotected) header.d=monom.org header.i=@monom.org header.a=rsa-sha256 header.s=v1-rsa-20260726 header.b=By2EJDDo
DKIM-Signature: v=1; a=ed25519-sha256; s=v1-ed25519-20260726; d=monom.org; c=relaxed/relaxed; r=y;
	h=Message-ID:Subject:To:From:Date; t=1797185181; bh=EBz3NFV58wzZPpuTlnuVMt4
	TeB3hhup9CIwd2C8t7DI=; b=DrUtACnCEhbUhNCzEO/wYBb+fl2yQrrNU7981/26A2zg0myTDJ
	AsQ4zQP3EIh7utvlyS856NpK5Dg+pCEXHDCw==;
DKIM-Signature: v=1; a=rsa-sha256; s=v1-rsa-20260726; d=monom.org; c=relaxed/relaxed; r=y;
	h=Message-ID:Subject:To:From:Date; t=1797185181; bh=EBz3NFV58wzZPpuTlnuVMt4
	TeB3hhup9CIwd2C8t7DI=; b=By2EJDDo/0Q64+TWWmue4bNd5WX6brdl6vXZwgLxicspQRKVBv
	CU00lil4F/nUY3X/p4PIjik00dMsbMY8UTAaa8EQbt9QJxLULDGvICa7+Y5AflRlPjnzcRISipX
	oWRv/6YXz78Bs48F57UUn/KdUsl9fXj1m9eZqqzx1HyfmuiymRSnORiNHjywGCZ92ZKd+1/z8Gr
	oYW51aWKO+slgMZ/VSc/jTql7MPE6oKKXFnbgQSMXGCYdr2Bn3wW5lmloCJ4DKsQhRtwEmnsrW+
	0KTT0SbjX/yOgKim5sJrQogOrNBH/HXrIgp8Swkki4EklRBnWVxBzKF4tdX9z1Udjsg==;
Date: Sun, 13 Dec 2026 19:06:21 +0100
From: Daniel Wagner <wagi@monom.org>
To: LKML <linux-kernel@vger.kernel.org>, linux-rt-users@vger.kernel.org, 
	stable-rt@vger.kernel.org, Steven Rostedt <rostedt@goodmis.org>, 
	Thomas Gleixner <tglx@linutronix.de>, Sebastian Andrzej Siewior <bigeasy@linutronix.de>, 
	Clark Williams <williams@redhat.com>
Subject: [ANNOUNCE] 6.12.121-rt26
Message-ID: <88399b6a-af4f-480f-8ba3-23a833332b9a@kernel.org>
X-Mailing-List: linux-rt-users@vger.kernel.org
List-Id: <linux-rt-users.vger.kernel.org>
List-Post: <mailto:linux-rt-users@vger.kernel.org>
List-Help: <mailto:linux-rt-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rt-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rt-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rt-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Hello RT-list!

I'm pleased to announce the 6.12.121-rt26 stable release.

Changes since 6.12.119-rt25:

  - none

The delta patch against 6.12.119-rt25 is appended below.

You can get this release via the git tree at:

  https://git.kernel.org/pub/scm/linux/kernel/git/rt/linux-stable-rt.git v6.12.121-rt26

  branch: v6.12-rt

Or to build 6.12.121-rt26 directly, the following patches should be applied:

  https://www.kernel.org/pub/linux/kernel/v6.x/linux-6.12.tar.xz

  https://www.kernel.org/pub/linux/kernel/v6.x/patch-6.12.121.xz

  https://www.kernel.org/pub/linux/kernel/projects/rt/6.12/older/patch-6.12.121-rt26.patch.xz

Signing key fingerprint:

  5BF6 7BC5 0826 72CA BB45  ACAE 587C 5ECA 5D0A 306C

All keys used for the above files and repositories can be found on the
following git repository:

   https://git.kernel.org/pub/scm/docs/kernel/pgpkeys.git

Enjoy!
Daniel

Changes from v6.12.119-rt25:
---
Daniel Wagner (2):
      Merge tag 'v6.12.121' into v6.12-rt
      v6.12.121-rt26
---
 localversion-rt | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
---
diff --git a/localversion-rt b/localversion-rt
index c5b71f9a229d..2e9afd4a0afd 100644
--- a/localversion-rt
+++ b/localversion-rt
@@ -1 +1 @@
--rt25
+-rt26
