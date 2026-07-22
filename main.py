import datetime
import os
import optparse


parser = optparse.OptionParser()
date = datetime.datetime.now().strftime("%m_%d_%Y___%H_%M_%S")

parser.add_option('-d', '--outdir', help="Report output directory", default=f"results/{date}")
parser.add_option('-f', '--testfolder', help="query string", default="tests")

options, args = parser.parse_args()

cmd = "robot -d %s %s" % (options.outdir, options.testfolder)

os.system(cmd)


