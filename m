Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=49.12.199.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797413912;
	b=GU6UXeVeC0Tx3oYwvrbvrY/O8qVxTdcc+ehETlmUY+xYNxXKnpGNIFPJnBMeYlEbSKkj
	 KHEWZ0uO/DXAEWcv6gwryx0Ik6v4x5wfemVMP5jeeZUy8drqNapGwFfEmcQz4J6FSIPJK
	 +raHXMOeJXFSlz/zIC4XNME1MSBGokd9p+vnLrNoyxYZ1ExcPUrR8T5/7yAa1aUOJXt4f
	 6NYqvF6iWJU3mB2chqIUKmMnEf7WKSA408ZDAyW6NHZMt3NWJ+8uot+JvmfKLjV2j1ziy
	 6WFxbQ+oLQeHmTJexoEiFOfbvWQ5wYyEyejoZ+RGQyhImxJsrDQwXnGGMn5qYZjGeKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797413912;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:Date:From:To:Subject:
	 Message-ID:MIME-Version:Content-Type:Content-Disposition;
	bh=Nv8q9+zn37ZdCLg0Bkew6/mxnLsJFV+yiDFmBLP6LQ4=;
	b=gV6qtCK6qUsLxbyYUnv7Od4RTF3PWdhau8DtyT3+og+LH6vqfTkhDawmpYYrx9m3CVts
	 x1rcRu7agfmU6jBRWahSKDypDi8KBdLlyMNUA6Kqykrgfek+XHxqXL7hwYd35QHtjGdkP
	 L4PijggWJAUhBe5AkBH1HhbYTemFb6WeKOJ8t2TXl/UeQmgHv0Xkkq+Fh5OoVPjBIn1d6
	 AXj+VqBnId8o+mJ6FnhtVzaDJp0Guex5cZQRCTR+dI5Onj0HEaYpixG8c8DDNbzaE+QWF
	 m4sedsa4cv5Fq+fxSJU2y6TmT9fkEBdUxFKr2IRpOxj1AQdD1rqBW0fMgEOzqNJEWkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=monom.org;
	spf=pass smtp.mailfrom=monom.org;
	dkim=pass header.d=monom.org header.i=@monom.org header.a=ed25519-sha256 header.s=v1-ed25519-20260726 header.b=RmcA4quh;
	dkim=pass header.d=monom.org header.i=@monom.org header.a=rsa-sha256 header.s=v1-rsa-20260726 header.b=AHkCGBjW;
	arc=none smtp.remote-ip=49.12.199.46
Received: from mail.nearlyone.de (mail.nearlyone.de [49.12.199.46])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBE24606A31F;
	Wed, 16 Dec 2026 09:38:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EBE24606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=monom.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=monom.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass header.d=monom.org header.i=@monom.org header.a=ed25519-sha256 header.s=v1-ed25519-20260726 header.b=RmcA4quh;
	dkim=pass (2048-bit key, unprotected) header.d=monom.org header.i=@monom.org header.a=rsa-sha256 header.s=v1-rsa-20260726 header.b=AHkCGBjW
DKIM-Signature: v=1; a=ed25519-sha256; s=v1-ed25519-20260726; d=monom.org; c=relaxed/relaxed; r=y;
	h=Message-ID:Subject:To:From:Date; t=1797413884; bh=Nv8q9+zn37ZdCLg0Bkew6/m
	xnLsJFV+yiDFmBLP6LQ4=; b=RmcA4quh7/YgYf27HE37GHpJwlzVtwCknQGEzy9hj3Gexn5z4a
	84J7095ikAjOXA3M9HqFkDtRyLohi5ORINBA==;
DKIM-Signature: v=1; a=rsa-sha256; s=v1-rsa-20260726; d=monom.org; c=relaxed/relaxed; r=y;
	h=Message-ID:Subject:To:From:Date; t=1797413884; bh=Nv8q9+zn37ZdCLg0Bkew6/m
	xnLsJFV+yiDFmBLP6LQ4=; b=AHkCGBjWeA8mPuLnluW8ZGY3fKWbhvgjxbrOJj69mD2e9GHFNw
	jnWpByFzVRdPt9rX/5bZ+mRbZjbWJ/BaGDICdKJUt9nB8hAHd2j3FVcDxHvLjXdvgLJeMOdKThA
	jmhDxuY1ERNbe0eZBrRl1uMfg7w5pvmeBAUNutQ22wLL+PlBbrkSzity9MTAvFjK2XwXXnxl2b+
	wNF5FTJSOr7eVOVcs07XWXF1OEYbq7pHz9gtkqJY8O+4szATMvF34mf8UOt4L85M68WsFJRl2/q
	yFzs6iIc9Tyvm7+LrIBsp5gLmkwSkgUacYTYJzzG3bJwUUfzWEzAYAcRhIJzbsTqNMw==;
Date: Wed, 16 Dec 2026 10:38:03 +0100
From: Daniel Wagner <wagi@monom.org>
To: LKML <linux-kernel@vger.kernel.org>, linux-rt-users@vger.kernel.org, 
	stable-rt@vger.kernel.org, Steven Rostedt <rostedt@goodmis.org>, 
	Thomas Gleixner <tglx@linutronix.de>, Sebastian Andrzej Siewior <bigeasy@linutronix.de>, 
	Clark Williams <williams@redhat.com>
Subject: [ANNOUNCE] 6.12.122-rt27
Message-ID: <8d955f1a-35e4-40e7-b309-d0b357ef8ead@kernel.org>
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

I'm pleased to announce the 6.12.122-rt27 stable release.

Changes since 6.12.121-rt26:

  - none

The delta patch against 6.12.121-rt26 is appended below.

You can get this release via the git tree at:

  https://git.kernel.org/pub/scm/linux/kernel/git/rt/linux-stable-rt.git v6.12.122-rt27

  branch: v6.12-rt

Or to build 6.12.122-rt27 directly, the following patches should be applied:

  https://www.kernel.org/pub/linux/kernel/v6.x/linux-6.12.tar.xz

  https://www.kernel.org/pub/linux/kernel/v6.x/patch-6.12.122.xz

  https://www.kernel.org/pub/linux/kernel/projects/rt/6.12/older/patch-6.12.122-rt27.patch.xz

Signing key fingerprint:

  5BF6 7BC5 0826 72CA BB45  ACAE 587C 5ECA 5D0A 306C

All keys used for the above files and repositories can be found on the
following git repository:

   https://git.kernel.org/pub/scm/docs/kernel/pgpkeys.git

Enjoy!
Daniel

Changes from v6.12.121-rt26:
---
Daniel Wagner (2):
      Merge tag 'v6.12.122' into v6.12-rt
      v6.12.122-rt27
---
 localversion-rt | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
---
diff --git a/localversion-rt b/localversion-rt
index 2e9afd4a0afd..be1e37b64ad0 100644
--- a/localversion-rt
+++ b/localversion-rt
@@ -1 +1 @@
--rt26
+-rt27
