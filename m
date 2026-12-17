Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797517801;
	b=LcqNhOVoB5SVL+tF7iMbnXHqmsPCTF0D70BGxpIgC4aeQ4J1ui8KYj4cFAA+EvRNIQwz
	 J8Xb9in9RpKc8MePJAPz6WJk7EMc/kIUURwsTAKMuPmafaYQaQm5Yx1Tu+wzJwszTCWns
	 R0kLvNDP7n7ReI1rM1k6U+Db5Zm4O2972g64YMGd6qKvL9lpFPDp3tDxfS7TBAaOtwRHg
	 6vjriRpm0+zw51R7Mw7R9dOp6pG8VsGoKah88PpEQwyDUZ537972E75umQpluYngHhQf6
	 V9KF96EbRebuU1zNSXEeXS+dKeqFjT6Hs9rn2pNJmH3MR5xMFxegtUnPPtFF2kRchmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797517801;
	h=Received:From:Subject:Date:Message-ID:To;
	bh=zYISM1Th6MMFxKjREvjchcpWydomqVQ/3cqmprL+T/Y=;
	b=2F5BiiJPrFpHtPNeWSPNRU1IhyB9X3J/EBnPl7EYgY5nHDGs2T53gpuHesKWB+blKABM
	 roxzEUS7Ik3199lhzV7b6Hd4H075DDGMm/Ypf0sXRsHAN4nMpyiFvSNQu424fKMayyvML
	 C6wYQzNklb1fLY0nC99T2zDUFYd4HNZMJOq+LBrG+3ZnLI1UuqvjpXPVtRTCaRHOoWKvf
	 D7N3ua30cL2RjOocQvkI4DnaCqKuMW2p5XrWB43/kRzLwWoVhnlEdTHI4xyqsJNdx13xr
	 fDqRVlG3hPDv4cTaNJwSpBanaMpHCc/BdmK6FHvBHEJTfMtNRbsviCza78kkTNsfOGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A69E606A329;
	Thu, 17 Dec 2026 14:30:01 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E3A701F00936;
	Thu, 17 Dec 2026 14:30:00 +0000 (UTC)
From: Clark Williams <williams@redhat.com>
Subject: [ANNOUNCE] 6.1.195-rt75
Date: Thu, 17 Dec 2026 14:28:54 -0000
Message-ID: <179751773432.1695808.10413630794302169999@demetrius>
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

I'm pleased to announce the 6.1.195-rt75 stable release.

You can get this release via the git tree at:

  git://git.kernel.org/pub/scm/linux/kernel/git/rt/linux-stable-rt.git

  branch: v6.1-rt
  Head SHA1: 9f07befcdf6d6541221e32270c0c8a8a7d72207f

Or to build 6.1.195-rt75 directly, the following patches should be applied:

  https://www.kernel.org/pub/linux/kernel/v6.x/linux-6.1.tar.xz

  https://www.kernel.org/pub/linux/kernel/v6.x/patch-6.1.195.xz

  https://www.kernel.org/pub/linux/kernel/projects/rt/6.1/patch-6.1.195-rt75.patch.xz


Enjoy!
Clark
