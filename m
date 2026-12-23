Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=49.12.199.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798036415;
	b=q811F0T7pfgLQ+0whXNuiK8tuwbSPfPyyENIxTQ5xI0CHkPC5A36Sz7Q7FxifU4pNyeK
	 bBAYQ/XjAsnisgAz/V2p40JhECYQii5kgK9qZwyiFvhEaz1WUIupyMJprYk7MtJ5Lki76
	 RQCNpuwp4wmplLXgzAlYIvfGsXn3WtvX3GgRLv786nxm9EIWiOcuEf9iV7C40fz/Owg9+
	 1vzhn639Gj8uuYJ2i6oHjBeILFvC6ikT9tU6URxVWT5lfdQjjarJpUabuYBXvrDn1ZSwA
	 lLODnpVOng9yjAquVPnokpZa18FzVJ0huiUj3gcWkdCBceJtJzWGJ3dWYrpPfQNuhIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798036415;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:Date:From:To:Subject:
	 Message-ID:MIME-Version:Content-Type:Content-Disposition;
	bh=t6KyERyP3mWK7FvWuuFgx2WQv2lxYrVRTOAyFYtbYZk=;
	b=UvqdVRoHnppP+OSW2JUaBX/iMLKtVZbLtoNuCE1Yqp9NZcP2LoXeeqp5KHinrOrEeVtD
	 9YDBVr6KD4WlhtsM3tFbBM73EAOAnpDhDltkAcXnVEY5vHoyTzU1SZWTBoSdLuHtVl8Zk
	 NPn+2moqTz9b87nNn+Bw0g7CiM8HLioId6Fha1iovOeJY3vgUKa+o+0iIdg68fBGueWfq
	 RCgeG+lqdi4IjBpGxjJXIwgMq4R87uNvRDK6EigzinPSOeaMYkM8PtfIN/jga01Dfde2o
	 hyMv6tB/SgExrITVn++zkfK3NE9KUlYfFz29kFYj0DgB6mZozer3UW0Db/KakkxG0qg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=monom.org;
	spf=pass smtp.mailfrom=monom.org;
	dkim=pass header.d=monom.org header.i=@monom.org header.a=ed25519-sha256 header.s=v1-ed25519-20260726 header.b=8XHhctQN;
	dkim=pass header.d=monom.org header.i=@monom.org header.a=rsa-sha256 header.s=v1-rsa-20260726 header.b=LEUffPXv;
	arc=none smtp.remote-ip=49.12.199.46
Received: from mail.nearlyone.de (mail.nearlyone.de [49.12.199.46])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2FA6606A31A;
	Wed, 23 Dec 2026 14:33:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B2FA6606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=monom.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=monom.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass header.d=monom.org header.i=@monom.org header.a=ed25519-sha256 header.s=v1-ed25519-20260726 header.b=8XHhctQN;
	dkim=pass (2048-bit key, unprotected) header.d=monom.org header.i=@monom.org header.a=rsa-sha256 header.s=v1-rsa-20260726 header.b=LEUffPXv
DKIM-Signature: v=1; a=ed25519-sha256; s=v1-ed25519-20260726; d=monom.org; c=relaxed/relaxed; r=y;
	h=Message-ID:Subject:To:From:Date; t=1798036386; bh=t6KyERyP3mWK7FvWuuFgx2W
	Qv2lxYrVRTOAyFYtbYZk=; b=8XHhctQN7b7WD0QCVdYgAzOq8Bu/XfQuX5Sx/EIcll8pybWCfS
	fOsN620dAh3SNrZRz6RZeL7NFvfrVlq2lUAg==;
DKIM-Signature: v=1; a=rsa-sha256; s=v1-rsa-20260726; d=monom.org; c=relaxed/relaxed; r=y;
	h=Message-ID:Subject:To:From:Date; t=1798036386; bh=t6KyERyP3mWK7FvWuuFgx2W
	Qv2lxYrVRTOAyFYtbYZk=; b=LEUffPXv/oLxwV/dWc6AfluWWxpQfD4RWXp7QkQLNGBIvyJzgm
	9wsbKJrD/A9sZTJZDO8BQ2IJkvFtQbiPWlBKoixKhxEuWCzkSIgWEua6njQi+iOKPu3J5Ox9vYp
	vXoZ09Yq1cqHgP8VsY4DGCIOKPBKDDXGnM7Un6Zk6LgXVZsTPzW6xMSDzGXkMA585f/w9IH01h1
	oE9J9V+0XYFkGYk5ACgB5XqS+vxy5GT8XGigUOW0F/NMLmzJY+H2kJj8JHAcBDjtaV6vDn0FW4H
	sCokv+ifQ3E8f1rBxhTn0OQOISF2OrfNagFt9igQpk9BVxggBVHfhNk54uZZ6gM2uzA==;
Date: Wed, 23 Dec 2026 15:33:05 +0100
From: Daniel Wagner <wagi@monom.org>
To: LKML <linux-kernel@vger.kernel.org>, linux-rt-users@vger.kernel.org, 
	stable-rt@vger.kernel.org, Steven Rostedt <rostedt@goodmis.org>, 
	Thomas Gleixner <tglx@linutronix.de>, Sebastian Andrzej Siewior <bigeasy@linutronix.de>, 
	Clark Williams <williams@redhat.com>
Subject: [ANNOUNCE] 6.12.123-rt28
Message-ID: <dd9e676a-67dd-43ff-adfd-0c606defa6ea@kernel.org>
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

I'm pleased to announce the 6.12.123-rt28 stable release.

Changes since 6.12.122-rt27:

  - none

The delta patch against 6.12.122-rt27 is appended below.

You can get this release via the git tree at:

  https://git.kernel.org/pub/scm/linux/kernel/git/rt/linux-stable-rt.git v6.12.123-rt28

  branch: v6.12-rt

Or to build 6.12.123-rt28 directly, the following patches should be applied:

  https://www.kernel.org/pub/linux/kernel/v6.x/linux-6.12.tar.xz

  https://www.kernel.org/pub/linux/kernel/v6.x/patch-6.12.123.xz

  https://www.kernel.org/pub/linux/kernel/projects/rt/6.12/older/patch-6.12.123-rt28.patch.xz

Signing key fingerprint:

  5BF6 7BC5 0826 72CA BB45  ACAE 587C 5ECA 5D0A 306C

All keys used for the above files and repositories can be found on the
following git repository:

   https://git.kernel.org/pub/scm/docs/kernel/pgpkeys.git

Enjoy!
Daniel

Changes from v6.12.122-rt27:
---
Daniel Wagner (2):
      Merge tag 'v6.12.123' into v6.12-rt
      v6.12.123-rt28
---
 localversion-rt | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
---
diff --git a/localversion-rt b/localversion-rt
index be1e37b64ad0..5a64c9c2ab61 100644
--- a/localversion-rt
+++ b/localversion-rt
@@ -1 +1 @@
--rt27
+-rt28
