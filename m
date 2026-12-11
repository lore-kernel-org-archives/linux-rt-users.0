Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796999564;
	b=mn+oUdsoH79ZhY3V8m3ym1KrXDO315HXdqhHvebNFilLR9BhlLBckTEWHZGPuuCLAmec
	 gNmTT5AZlNL6DpezaCmo/Xtovjv/A6bsJmPPNgu/ChrIUUpWgt44q2NLXD+7Y5MZ41fN/
	 9mK053U8U4BAKHCkv1uxXuG8txU1UOhw9n4aUGpS6l09jFteZ3rrn/+IP9SsLC0Mk7LlM
	 d8OISSvvShBqcLPezvhHMHxOHrs9IJ9Lduq9TTPlJh2Gqod4nykFKG2ByYmtF6A1UKOVK
	 IZrts2vFzCkMycxISzmUltgS/flmwP5Mk9pFR881cKrBxBE/7PY2REMk16QlveKnf4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796999564;
	h=Received:From:Subject:Date:Message-ID:To;
	bh=QwOz2YF1V/Bo8zeiZfEQDWmyVWDAc0sEE0UFUzl1sJQ=;
	b=3nBv7xKZ3LhUX2HbZcTvCW+WKYqXzKb2iYKGnOXE6c0tk3oAzUJjY1xriWa4Qaxp46cr
	 7JlBOIc2B0pKWFtL5BC2fxR9zgS3NI1f9/DpV18mrlqVhHLGBbkd0tj3xTR+U5u42vKp1
	 +hzawqgj3vy9rsjiktHQ5azwrsJX96JvaDt6YvCeZyR5g8LuXusaEP7XUdoNec9jm6PYP
	 UhP0j5EoQTZggSFQb6P2HIBFSBPXpbnYvAs4X09WC6oTJo1llM4CeMuRiVt4mAqDNK9a8
	 dDXN3fCuOi60wbOk3skXXGQHIDEV8fxcoyk5UA/UlOjhxmZe/R0d9x3w1hkHUum0ShQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0C08606A31D;
	Fri, 11 Dec 2026 14:32:43 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9E9C71F01563;
	Fri, 11 Dec 2026 14:32:43 +0000 (UTC)
From: Clark Williams <williams@redhat.com>
Subject: [ANNOUNCE] 6.1.194-rt74
Date: Fri, 11 Dec 2026 14:31:56 -0000
Message-ID: <179699951630.223109.14561369040143783112@demetrius>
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

I'm pleased to announce the 6.1.194-rt74 stable release.

You can get this release via the git tree at:

  git://git.kernel.org/pub/scm/linux/kernel/git/rt/linux-stable-rt.git

  branch: v6.1-rt
  Head SHA1: 0cfee6adba9a128d25761435458beb1381511723

Or to build 6.1.194-rt74 directly, the following patches should be applied:

  https://www.kernel.org/pub/linux/kernel/v6.x/linux-6.1.tar.xz

  https://www.kernel.org/pub/linux/kernel/v6.x/patch-6.1.194.xz

  https://www.kernel.org/pub/linux/kernel/projects/rt/6.1/patch-6.1.194-rt74.patch.xz


Enjoy!
Clark
