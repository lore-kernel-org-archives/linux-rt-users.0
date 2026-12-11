Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796999323;
	b=rN4GUkTekdcXWP8jyvYR9Z6QEvJIWSItX5zLEhu6IZVgIRebE6aQ/BaM6n1iZ1UkjwzM
	 uCubJAllMRzW4jFuQ+p0t8UP8bexMce11hhIgTrykfpidH4YpdnR8cxLjiTIhUxH0kOGF
	 B0IBcSX0gasQvLHwy1XwPaA7FKwQTDJjam4GdCVzovYRa8kcTglEh9PguR0eRyD6MZ5GE
	 Y3YdAIiViPylMjHgspeV/OsorltCI7fjpT1qz/lzAfFng+hi9HRe7IVCQRfWpFCVbjCuL
	 mnwKXz7oByZQy8Gv4Ya8LJiCcbpfP1Ht+AwH5aU9N0CVlQBqRuqra4a6eQE+lF6cwMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796999323;
	h=Received:From:Subject:Date:Message-ID:To;
	bh=r7q3ekOcBcS+H1LxBsA5iwOSIsX4CihGGF2+J9/czPU=;
	b=dyGVC/xM/r4Xo0FNgWnekYq1OfKRi1wQqJngKionckv692k/2tE7OTsV/YoGd9edzYsd
	 MFfbYx/SZtLW+daoS7t454yvxh1IJ73qqfZfHrG1RW2kIQ04cg2DcI6CFvQc8EsJrEp8l
	 cNGsiOjbM44AvI+1vGk7HrXcUkVj/qGUYLywGw5xw0inaIHmV9wcN6AbxTxg+I0kplnvV
	 hbZ2UC83vGQUh5tfX7kKKvt83zEcVpFf4wnA6gAj1Xzreun/VPIx+W75U+tWWiM4TexZY
	 OnhL3Ynk4zZv2G4KzLXftpT6YhsMSLHN6lHjDTLVMtY5j8KYTyJxVE7Cl2DvcUB1uNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46C62606A33A;
	Fri, 11 Dec 2026 14:28:43 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A2A8E1F01562;
	Fri, 11 Dec 2026 14:28:42 +0000 (UTC)
From: Clark Williams <williams@redhat.com>
Subject: [ANNOUNCE] 6.6.164-rt86
Date: Fri, 11 Dec 2026 14:27:51 -0000
Message-ID: <179699927189.210528.12531094104531103241@demetrius>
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

I'm pleased to announce the 6.6.164-rt86 stable release.

You can get this release via the git tree at:

  git://git.kernel.org/pub/scm/linux/kernel/git/rt/linux-stable-rt.git

  branch: v6.6-rt
  Head SHA1: 605da8aaed87e1331b5a40a2ef42455c11faed62

Or to build 6.6.164-rt86 directly, the following patches should be applied:

  https://www.kernel.org/pub/linux/kernel/v6.x/linux-6.6.tar.xz

  https://www.kernel.org/pub/linux/kernel/v6.x/patch-6.6.164.xz

  https://www.kernel.org/pub/linux/kernel/projects/rt/6.6/patch-6.6.164-rt86.patch.xz


Enjoy!
Clark
