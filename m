Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795982739;
	b=rmcsVlx80LEy9dfohXOEuZ63ZbzpYynH2prsh8WkegK0rEIyv0xOrIWGiwjcMsgiNc5+
	 VvPTC9RdFQgNvIxSukJFI0SfW1xj2yDRJVV01dNP9IlvLH6rXMfitfeTkeeI4xsu38qCN
	 L41B3M0L/B1NgbFOWDDXZOFk7cUE6m37EN90Vd+fDDxM++W4hBDWo9I/M6nhkPO/vsRKA
	 HvtNWXF/pnhjrOMq5oPCFCM6GgVn+mOlEQ7NKknCxpsUNwNRfirM3U53id7S1WAIoyLa8
	 1FJiXljRIyRNsH8Dq03Kyik8rii5Vwu5BcXmLZC0KOCR4XW5UB7kaHCgzOHEUltnWdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795982739;
	h=Received:From:Subject:Date:Message-ID:To;
	bh=QUEtDnNJkOM8S17tbG8qV2U2qhOGykSE+qNCoKA07GQ=;
	b=qdnLg4jCPxSGwguZKa3hbO1eh4mQ3YeNzXoVF2GItbNRIIXALtnHeRq6ZeR8ycnXzhUT
	 wlWKmIHEZZVzLJKWT3FvUwXG/irD7jCwr1iL8xtTr0VicW4F2k0BsQcjModWTrS73sqE8
	 ZdDW4dWDecRJ5rScjykyb5KOdmBwgXD2zoRYwWDZVm6xqU1uxTl1NHL7YbleVs2/yF7w9
	 JfTrurEeocJj63AR8DF1CKaFh8ScUvFoQGMPBsxH6VJyPq3uLzxjpvLGrV5ZeadqErm3M
	 BWZHW1eGGADZBaADPKB6tnFn1HcAOTtevOhwqgYDuhnSFSZmu96ATsamoVs9QOyUR/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17F8A606A31C;
	Sun, 29 Nov 2026 20:05:38 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7CB161F00897;
	Sun, 29 Nov 2026 20:05:38 +0000 (UTC)
From: Clark Williams <williams@redhat.com>
Subject: [ANNOUNCE] 6.1.193-rt73
Date: Sun, 29 Nov 2026 20:04:58 -0000
Message-ID: <179598269873.1374867.7834355305932770405@demetrius>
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

I'm pleased to announce the 6.1.193-rt73 stable release.

You can get this release via the git tree at:

  git://git.kernel.org/pub/scm/linux/kernel/git/rt/linux-stable-rt.git

  branch: v6.1-rt
  Head SHA1: 778eef37cd31c67a42550ee7c302788a00629d37

Or to build 6.1.193-rt73 directly, the following patches should be applied:

  https://www.kernel.org/pub/linux/kernel/v6.x/linux-6.1.tar.xz

  https://www.kernel.org/pub/linux/kernel/v6.x/patch-6.1.193.xz

  https://www.kernel.org/pub/linux/kernel/projects/rt/6.1/patch-6.1.193-rt73.patch.xz


Enjoy!
Clark
