Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797512728;
	b=yr6tK+XCO/HTzojH1G6x9OInj1x+S91Ox6BgQI8flLxFhXW/LK4bPrTHrOh4suQEGwSH
	 S6t7qMB+EyXe6M74DjC6EIcXDi1Zm3h2UaQzJeYdlCTHfrLxx5YsJy0H7Gj1uzRHDFl+b
	 2DTEEWo4SEnsmALwRDKnJV8fFoT5Fupz4kkx8BmdcDUCmVoP/EkhBctf9j0/H+VTpF6/X
	 HdFMPOMi/ULpvkMub4lS57UkT3t8ZSeFvWSXdPB3YElbd2TCyjUIQ+sZkZawrp5c6lOMs
	 cOsGTtmhaR54T8GT7rbybyYBHlqph4mYsXGDbN/Z8wGesylRz4/oDlqbBY9mkWgw6jw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797512728;
	h=Received:From:Subject:Date:Message-ID:To;
	bh=qU5w1xL83z27qfgG7p9yOcN3/3cQ1n1SyY6Y8TsbBzo=;
	b=aiI6qwv21yrvzW61JttF8xNS5He4X6+YSnTF+/ieE8kN4e7a3GI51fpsJmhGmT/57bf8
	 G+BurzMg45AJz3Jy0HF2dVeNW19v1R1ltx+exk3j2ovWzAQJOEuSJmDHc9cFYzE61FxoX
	 2y0caebAvpJeV14Xo2eNbb6UV9kcxl/lWSKRBRdZDc29mLlNTNBVJHVPoGzXj97o6SmuJ
	 p2WXFUKNLLHNcPSYIejNpE13cQhvZnMClcLJLjQXxFZ069s7tKCOT8EsyE+g8c1CKEzjN
	 tqneK04p43kqRKyKIKbzK+V4QCUvD4y5BmYN6r56Cj5mnJza2lhwhbXTPv3GUpp5olQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9121606A31D;
	Thu, 17 Dec 2026 13:05:28 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2086D1F00936;
	Thu, 17 Dec 2026 13:05:28 +0000 (UTC)
From: Clark Williams <williams@redhat.com>
Subject: [ANNOUNCE] 6.6.165-rt87
Date: Thu, 17 Dec 2026 13:04:19 -0000
Message-ID: <179751265954.1612931.6026090130924329636@demetrius>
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

I'm pleased to announce the 6.6.165-rt87 stable release.

You can get this release via the git tree at:

  git://git.kernel.org/pub/scm/linux/kernel/git/rt/linux-stable-rt.git

  branch: v6.6-rt
  Head SHA1: 7f2ad14c6a69b699ee457e4a0e9af488e78e2a07

Or to build 6.6.165-rt87 directly, the following patches should be applied:

  https://www.kernel.org/pub/linux/kernel/v6.x/linux-6.6.tar.xz

  https://www.kernel.org/pub/linux/kernel/v6.x/patch-6.6.165.xz

  https://www.kernel.org/pub/linux/kernel/projects/rt/6.6/patch-6.6.165-rt87.patch.xz


Enjoy!
Clark
