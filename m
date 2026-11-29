Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795982577;
	b=RPAU5jy3hdd4Yr7pRft6X7ka68w0KqMTiNrfAhAmmQszEuzUKbWZUEJjDH3R4GEi7svJ
	 TbRFqCgU7u6R+795FkHog8pk431v8JpWh7O7vIreVKFN9lM+p2dlgvkhhu/FfzfawYutq
	 ODwpvmzyXHjSTL7gbF7R48+CMSudiRGT2uWeUuWLhRILYXkMp3nvVu5dwSZ1qLDvf2Aac
	 t+0Z/zb3pAap7cPpVUoq0mzc1ZSVWHaPeB/F97CVs5HSpSbpMC5gXmp6iQ1VmSNbu7pYh
	 GnLDhnUhPmjqt3T0zAtkj5W7txeznUfD39ruvpdHkbQdQOcyvKLt5kwbkug410K+9gA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795982577;
	h=Received:From:Subject:Date:Message-ID:To;
	bh=iijUTHteQ2p3a/4IBLgTIlGx3ypN9MA9xjh2tAMrywE=;
	b=Gt3fH6FcU+UcMVr4dsGaVeyswf0r5WH4KnOWv3Z4AJGRY56z5qj2L2rs0FUaEq0aoMIF
	 wEspBpQqvXxRMvKars+t4Yj6peKkvju7vfC8z7SmGD1APpnhjk2X+812BV7/Ao7tOI4pZ
	 YvSVPpZC3l1rwnc6LVQl28/JHbwLiIgyELKSqKl253T41ok7rE+zsOjMOwUT60GaKJ6Ab
	 RQe1281qMsDOrgHtvTybxghYxhwiU3SQJyDPqsNdIjDHy+NPLkZkxsMyaAzh/VzpBiZu3
	 qcl8IzX3e2vhT/1k1ZozYoPJC7fMQ/9CIua0rUahnWJld4hgwO5e24bjXWGZy0QfGUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3687606A31C;
	Sun, 29 Nov 2026 20:02:57 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 421DB1F0089A;
	Sun, 29 Nov 2026 20:02:57 +0000 (UTC)
From: Clark Williams <williams@redhat.com>
Subject: [ANNOUNCE] 6.6.163-rt85
Date: Sun, 29 Nov 2026 20:01:56 -0000
Message-ID: <179598251636.1364259.15538467623805691335@demetrius>
To: LKML <linux-kernel@vger.kernel.org>,linux-rt-users <linux-rt-users@vger.kernel.org>,Steven Rostedt <rostedt@goodmis.org>,Thomas Gleixner <tglx@linutronix.de>,Carsten Emde <C.Emde@osadl.org>,John Kacur <jkacur@redhat.com>,Sebastian Andrzej Siewior <bigeasy@linutronix.de>,Daniel Wagner <daniel.wagner@suse.com>,Tom Zanussi <tom.zanussi@linux.intel.com>,Clark Williams <williams@redhat.com>,Pavel Machek <pavel@denx.de>,Joseph Salisbury <joseph.salisbury@oracle.com>,Luis Claudio R. Goncalves <lgoncalv@redhat.com>,Stable RT List <stable-rt@vger.kernel.org>
X-Mailing-List: linux-rt-users@vger.kernel.org
List-Id: <linux-rt-users.vger.kernel.org>
List-Post: <mailto:linux-rt-users@vger.kernel.org>
List-Help: <mailto:linux-rt-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rt-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rt-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rt-users+owner@vger.kernel.org>
Precedence: list

Hello RT-list!

I'm pleased to announce the 6.6.163-rt85 stable release.

You can get this release via the git tree at:

  git://git.kernel.org/pub/scm/linux/kernel/git/rt/linux-stable-rt.git

  branch: v6.6-rt
  Head SHA1: 352f6939ea5a837f937d374b42b4d26c799b6583

Or to build 6.6.163-rt85 directly, the following patches should be applied:

  https://www.kernel.org/pub/linux/kernel/v6.x/linux-6.6.tar.xz

  https://www.kernel.org/pub/linux/kernel/v6.x/patch-6.6.163.xz

  https://www.kernel.org/pub/linux/kernel/projects/rt/6.6/patch-6.6.163-rt85.patch.xz


Enjoy!
Clark
